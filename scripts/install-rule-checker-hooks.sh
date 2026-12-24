#!/bin/sh
# Point this clone at the committed hooks in .githooks.
# Run from anywhere inside the repository:
#   sh scripts/install-rule-checker-hooks.sh

set -eu

ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
git config core.hooksPath .githooks
echo "Git hooks path set to .githooks"
