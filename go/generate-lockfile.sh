#!/usr/bin/env sh
set -eu
go mod tidy
echo "Generated go.sum (and normalized go.mod). Commit both before scanning."
