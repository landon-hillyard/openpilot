#!/usr/bin/env bash
# Installs the fork's pre-push hook (replaces the stock git-lfs one, which it calls itself).
set -euo pipefail
ROOT="$(git rev-parse --show-toplevel)"
HOOKS="$(git rev-parse --git-path hooks)"
mkdir -p "$HOOKS"
cp "$ROOT/fork/pre-push" "$HOOKS/pre-push"
chmod +x "$HOOKS/pre-push" "$ROOT/fork/gen_fork_status.sh"
git config fork.base "${FORK_BASE:-v0.11.2}"
echo "Installed pre-push hook to $HOOKS/pre-push (fork.base=$(git config fork.base))"
