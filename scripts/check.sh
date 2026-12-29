#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
git --version
git rev-parse --verify HEAD
git status --short --branch
for tool in python3 node npm; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf '%s ' "$tool"
    "$tool" --version || echo 'unavailable (optional)'
  else
    echo "$tool missing (optional)"
  fi
done
git diff --check
git diff --cached --check
echo 'Git checks passed'
