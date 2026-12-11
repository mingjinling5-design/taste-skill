#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
script="$root/skill.sh"

# Sourcing usage must return to the caller instead of closing its shell.
output="$(bash -c 'script=$1; shift; source "$script"; echo caller-still-running' _ "$script")"
[[ "$output" == *caller-still-running* ]]
[[ "$output" == *Usage:* ]]

# Direct execution still succeeds without arguments.
bash "$script" >/dev/null

# Successful and failing lookups keep their existing output/exit contracts.
[[ "$(bash "$script" taste-skill)" == 'skills/taste-skill/SKILL.md' ]]
if bash "$script" no-such-skill >/dev/null 2>&1; then
  echo 'Unknown skill unexpectedly succeeded' >&2
  exit 1
fi
if bash -c 'source "$1" no-such-skill' _ "$script" >/dev/null 2>&1; then
  echo 'Unknown sourced skill unexpectedly succeeded' >&2
  exit 1
fi

echo 'skill registry tests passed'
