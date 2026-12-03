#!/usr/bin/env bash
# R10: package:http may be imported only in lib/core/api/* and *_repository.dart.
# Prints nothing when the layers are clean; prints offenders and exits 1 otherwise.
bad=$(grep -rl "package:http" lib/ | grep -v -E "^lib/core/api/|_repository\.dart$")
if [ -n "$bad" ]; then
  echo "$bad"
  exit 1
fi
