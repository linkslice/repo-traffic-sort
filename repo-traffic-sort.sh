#!/usr/bin/env bash

set -euo pipefail

METRIC="${1:-views}"

if [[ "$METRIC" != "views" && "$METRIC" != "clones" ]]; then
  echo "Usage: $0 [views|clones]"
  exit 1
fi

command -v gh >/dev/null || { echo "gh CLI required"; exit 1; }
command -v jq >/dev/null || { echo "jq required"; exit 1; }

USER="$(gh api user -q .login)"

echo "Fetching repo list for $USER…" >&2

repos=$(gh repo list "$USER" --limit 200 --json name -q '.[].name')

printf "%-35s %10s %10s\n" "REPO" "TOTAL" "UNIQUES"
printf "%-35s %10s %10s\n" "----" "-----" "-------"

while read -r repo; do
  data=$(gh api "repos/$USER/$repo/traffic/$METRIC" 2>/dev/null || true)

  if [[ -z "$data" ]]; then
    total=0
    uniques=0
  else
    total=$(jq '.count // 0' <<<"$data")
    uniques=$(jq '.uniques // 0' <<<"$data")
  fi

  printf "%-35s %10s %10s\n" "$repo" "$total" "$uniques"

done <<<"$repos" | sort -k2 -nr

