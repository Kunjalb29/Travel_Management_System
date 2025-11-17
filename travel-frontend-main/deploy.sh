#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

echo "Pulling latest images..."
docker-compose pull frontend || true

echo "Restarting frontend..."
docker-compose up -d --remove-orphans --no-build

echo "Cleaning old images..."
docker image prune -f || true

echo "Deployed at $(date)"
