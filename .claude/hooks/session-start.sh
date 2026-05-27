#!/bin/bash
set -euo pipefail

# Only run in remote (cloud) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Setting up cloud container environment..."

# Persist useful env vars for the session
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo 'export PATH="$PATH:/home/user/.local/bin"' >> "$CLAUDE_ENV_FILE"
fi

echo "Environment setup complete."
