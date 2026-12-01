#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
for A in Win32 x64 ARM64
do
  rm -rf $A
  cmake -S . -B $A -A $A
  cmake --build $A --config Release
done
