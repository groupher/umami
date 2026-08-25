#!/bin/sh

set -eu

: "${DIRECT_DATABASE_URL:?DIRECT_DATABASE_URL must be set for release migrations}"

export DATABASE_URL="${DIRECT_DATABASE_URL}"
exec npm run update-db
