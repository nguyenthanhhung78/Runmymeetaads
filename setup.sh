#!/usr/bin/env bash
set -e
python3 -m venv .venv && . .venv/bin/activate
pip -q install -e vendor/meta-ads-mcp pytest pytest-asyncio
[ -f .env ] || cp .env.example .env
echo "Done. Fill .env, then: set -a; . ./.env; set +a; claude"
