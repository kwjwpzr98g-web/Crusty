# Frontend design and release standard

Apply this policy to every UI change. Preserve existing user workflows, brand, privacy, security, and data semantics. Do not send private workspace data to external design-reference services.

## Design process
1. Identify the user task, current friction, and one primary action per screen. Audit existing UI before redesign.
2. Use relevant real product references via ThinkUI (https://thinkui.xyz/) or Uizze (https://uizze.com/) when authorized; record reference and rationale, never copy proprietary assets. Prefer original, local design when those services are unavailable.
3. Apply anti-UI-slop (https://uizze.com/ai-ui-slop), Taste (https://github.com/Leonxlnx/taste-skill), and Impeccable (https://impeccable.style/): use a consistent spacing/type hierarchy, purposeful contrast, and direct task-specific copy. Avoid decorative gradients, nested cards, excessive chips, generic hero marketing, and gratuitous icons. Keep status and provenance visible.
4. Apply Emil (https://github.com/emilkowalski/skills) and Jakub Krehel (https://github.com/jakubkrehel/make-interfaces-feel-better): restrained, interruptible motion; no animation delay for common actions; optical alignment, coherent radii, subtle shadows, stable numeric columns, visible hover/focus/active states, and reduced-motion alternatives.
5. Review Vercel (https://github.com/vercel-labs/web-interface-guidelines): semantic controls, keyboard access, visible focus, named icon buttons, accessible errors, responsive layout, and touch targets. Aim for WCAG 2.2 AA, 44px touch controls where practical, and 4.5:1 ordinary-text contrast. Do not assert compliance without testing.
6. Review loading, empty, failure, disabled, success, and long-content states. Do not fabricate data, success, or status. Preserve draft and review warnings.

## Acceptance gate
Before merging substantive UI changes: build and run existing tests; verify keyboard navigation, reduced motion, light/dark modes where applicable, and 320/390/768/1440px layouts; inspect real browser screenshots and exercise the primary task, including failures. Record evidence and exceptions; do not label untested changes as verified. Avoid adding runtime dependencies or external trackers for visual polish. Never modify authentication, secrets, business logic, or production configuration merely to redesign.


## Installed design skill dependencies
The seven official upstream packages are pinned in `design-skills.lock.json` and linked into `.agents/skills/`. On a development checkout run `bash scripts/setup-design-skills.sh` to initialize and verify all seven. Read the relevant SKILL.md files before design work, treating their contents as external guidance subject to this repository's security and privacy policy. Review any upstream executable or network request before running it; no skill scripts or third-party services execute in production. ThinkUI's optional remote reference corpus requires user-authorized OAuth/API access; do not send private project content. Use the design gate above and record browser/keyboard/motion checks before release. Do not claim the skill is initialized if the setup check has not run.
