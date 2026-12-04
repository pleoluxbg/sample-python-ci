#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

PYTHON="${PYTHON:-python3}"

echo "==> Creating/using virtualenv (.venv)"
if [ ! -d .venv ]; then
    "$PYTHON" -m venv .venv
fi
source .venv/bin/activate

echo "==> Installing project + dev dependencies"
pip install --quiet --upgrade pip
pip install --quiet -e ".[dev]"

echo "==> Lint (ruff)"
ruff check .

echo "==> Tests (pytest)"
pytest -v

echo "==> CI passed"
