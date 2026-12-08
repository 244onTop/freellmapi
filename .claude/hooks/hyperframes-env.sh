#!/usr/bin/env bash
# SessionStart: point HyperFrames at a local chrome-headless-shell if one exists
# (fast BeginFrame capture). Exported only when the binary is present, because
# HyperFrames refuses to render when HYPERFRAMES_BROWSER_PATH names a missing file.
[ -n "${CLAUDE_ENV_FILE:-}" ] || exit 0
for b in /opt/pw-browsers/chromium_headless_shell-*/chrome-headless-shell-linux64/chrome-headless-shell; do
  if [ -x "$b" ]; then
    echo "export HYPERFRAMES_BROWSER_PATH=\"$b\"" >> "$CLAUDE_ENV_FILE"
    break
  fi
done
exit 0
