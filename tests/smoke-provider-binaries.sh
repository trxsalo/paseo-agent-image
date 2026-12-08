#!/bin/sh
set -eu

for cli in codex claude copilot opencode pi omp agy gh; do
  command -v "$cli" >/dev/null 2>&1 || {
    printf 'missing provider CLI: %s\n' "$cli" >&2
    exit 1
  }
done

# These version checks must not perform provider authentication.
for cli in codex claude copilot opencode pi omp gh; do
  if output=$(timeout 45s "$cli" --version 2>&1); then
    :
  else
    status=$?
    printf 'CLI version check failed: %s (exit %s)\n%s\n' "$cli" "$status" "$output" >&2
    exit 1
  fi
done

test -x "$(command -v agy)"
paseo-acp check
printf 'provider_cli_smoke=passed\n'
