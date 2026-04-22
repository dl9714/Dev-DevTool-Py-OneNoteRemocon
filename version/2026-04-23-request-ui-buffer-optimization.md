# OneNote Remocon Version Note

- Version: 2026.04.23-request-ui-buffer-optimization-1
- Date: 2026-04-23

## Scope

- Refined the request buffer UI flow in `src/ui/main_window.py`.
- Reduced redundant preview refreshes while typing in request fields.
- Reduced repeated list rebuilds for request skill/package selectors.
- Reduced repeated request-buffer state serialization and settings writes.
- Kept request preview scroll position stable across text updates.

## Verification

- `py -3.12` `py_compile` check passed for `src/ui/main_window.py`.
- Offscreen Qt instantiation checks passed for request-buffer and skill/package flows.
