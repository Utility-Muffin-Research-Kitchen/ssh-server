#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="${LEAF_WORKSPACE_DIR:-$(cd "$SCRIPT_DIR/../.." && pwd)}"
LEAF_DIR="$WORKSPACE_DIR/Leaf"

if [ ! -f "$LEAF_DIR/Makefile" ]; then
    echo "Leaf checkout not found: $LEAF_DIR" >&2
    echo "Run app deployment from Leaf: make stage-app APP=ssh-server DEVICE=mlp1" >&2
    exit 1
fi
# Only Leaf 0.14 (stock LoongOS) stages this app; Leaf 1.x has no stage-app.
if [ ! -f "$LEAF_DIR/stage/mlp1.mk" ]; then
    echo "$LEAF_DIR has no stage-app: ssh-server is for Leaf 0.14 on stock LoongOS." >&2
    echo "Switch that checkout to Leaf's release/0.14 branch, or set LEAF_WORKSPACE_DIR to a workspace whose Leaf is on it." >&2
    exit 1
fi

exec make -C "$LEAF_DIR" stage-app APP=ssh-server DEVICE=mlp1
