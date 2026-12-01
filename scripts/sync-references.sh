#!/usr/bin/env bash
# Refresh vendored Diátaxis texts from the official repository.
# Usage: scripts/sync-references.sh [ref]   (default ref: main)
set -euo pipefail

ref="${1:-main}"
base="https://raw.githubusercontent.com/evildmp/diataxis-documentation-framework/${ref}"
dest="$(dirname "$0")/../skills/documentation-writer/references"

pages=(
  compass map tutorials how-to-guides reference explanation
  tutorials-how-to reference-explanation how-to-use-diataxis quality foundations
)

for page in "${pages[@]}"; do
  curl -fsSL "${base}/source/${page}.rst" -o "${dest}/${page}.rst"
done
curl -fsSL "${base}/LICENSE.rst" -o "${dest}/LICENSE.rst"

git -C "${dest}" diff --stat -- .
