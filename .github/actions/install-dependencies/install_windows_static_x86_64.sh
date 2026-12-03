#!/usr/bin/env bash

set -e
set -x

source "$( dirname "$0" )/common.sh"

# All of these are already installed on the runner
# choco install cmake ninja vswhere
choco install aria2 7zip
# Ensure we have the latest LLVM
choco upgrade llvm -y

verify_required_env_variables_set

make_build_env_available "7z"

aria2c "https://dl.mumble.info/build/extra/asio_sdk.zip" --out "asio_sdk.zip"
extract_with_progress "asio_sdk.zip" "${GITHUB_WORKSPACE}/3rdparty/asio"

aria2c "https://dl.mumble.info/build/extra/g15_sdk.zip" --out "g15_sdk.zip"
extract_with_progress "g15_sdk.zip" "g15_sdk"
mv "g15_sdk/LCDSDK" "${GITHUB_WORKSPACE}/3rdparty/g15"
rm -rf "g15_sdk"

aria2c "https://github.com/oleg-shilo/wixsharp/releases/download/v1.19.0.0/WixSharp.1.19.0.0.7z" --out "WixSharp.7z"
extract_with_progress "WixSharp.7z" "C:/WixSharp"

git clone "https://github.com/nathan818fr/vcvars-bash.git" "C:/vcvars-bash"

# No database server is set up: this job builds the client only, and the database
# tests come with the server (see src/tests/TestDatabase/CMakeLists.txt).
