#!/usr/bin/env bash
set -euo pipefail

TOPICS=(
  "assets.discovered"
  "findings.raw"
  "findings.diffed"
  "findings.dlt"
)

for topic in "${TOPICS[@]}"; do
  docker exec prowl-redpanda rpk topic create "$topic" --partitions 3 --replicas 1 || true
done

docker exec prowl-redpanda rpk topic list