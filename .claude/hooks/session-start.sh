#!/bin/bash
set -euo pipefail

# Claude Code on the web starts each session in a fresh container without
# node_modules; local checkouts manage their own installs.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# package.json's "packageManager" pins pnpm@11.17.0 with an integrity hash,
# which corepack enforces.
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
corepack enable

# Frozen: pnpm-workspace.yaml's minimumReleaseAge policy makes fresh
# resolution diverge from CI. Incremental against the pnpm store, so runs
# from a cached container are near-instant no-ops.
pnpm install --frozen-lockfile
