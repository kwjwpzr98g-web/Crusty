#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git submodule update --init -- .design-vendor/
python3 - <<'PY'
import json, pathlib, subprocess
data=json.loads(pathlib.Path("design-skills.lock.json").read_text())
for skill in data["skills"]:
    vendor=pathlib.Path(".design-vendor")/skill["name"]
    actual=subprocess.check_output(["git","-C",str(vendor),"rev-parse","HEAD"],text=True).strip()
    assert actual==skill["commit"], f"Unexpected revision: {skill['name']}"
    entry=pathlib.Path(skill["entry"])
    assert entry.is_file(), f"Missing skill: {entry}"
    assert entry.resolve().is_relative_to(vendor.resolve()), f"Unexpected skill location: {entry}"
    print(f"Verified {skill['name']}: {actual[:12]}")
PY
