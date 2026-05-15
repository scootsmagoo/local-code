#!/usr/bin/env bash
# Source before npm install / compile on macOS when Command Line Tools ship libc++ only under the SDK
# (broken pkgutil receipts / empty CLT c++ headers). Optional: install portable Node into .build/nodejs-portable.
# Usage: source ./scripts/darwin-sdk-libcxx-env.sh
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export SDKROOT="${SDKROOT:-/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk}"
export CC="clang -isysroot ${SDKROOT}"
export CXX="clang++ -isysroot ${SDKROOT} -stdlib=libc++ -isystem ${SDKROOT}/usr/include/c++/v1 -std=c++20"
export VSCODE_USE_SDK_LIBCXX=1
if [[ -x "${ROOT}/.build/nodejs-portable/bin/node" ]]; then
	export PATH="${ROOT}/.build/nodejs-portable/bin:${PATH}"
fi
