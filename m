From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.triton
Date: Mon, 30 Dec 2024 02:35:50 +0000
Message-ID: <369284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369284
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *python312Packages.markitdown*

## Build log

Build Log
```
❯ nix shell nixpkgs#python312Packages.markitdown
error: builder for '/nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv' failed with exit code 1;
       last 25 log lines:
       > # | >>>>>>
       > # `-----------------------------
       > # error: command failed with exit status: 1
       >
       > --
       >
       > ********************
       > Testing:  0.. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90..
       > ********************
       > Failed Tests (2):
       >   MLIR :: Dialect/SPIRV/IR/availability.mlir
       >   MLIR :: Dialect/SPIRV/IR/target-env.mlir
       >
       >
       > Testing Time: 137.91s
       >
       > Total Discovered Tests: 62430
       >   Skipped          :   336 (0.54%)
       >   Unsupported      : 23826 (38.16%)
       >   Passed           : 38198 (61.19%)
       >   Expectedly Failed:    68 (0.11%)
       >   Failed           :     2 (0.00%)
       > FAILED: CMakeFiles/check-all /build/source/llvm/build/CMakeFiles/check-all
       > cd /build/source/llvm/build && /nix/store/c1r53bm7qq1nkn9s263yv4z1f8x2zr1w-python3-3.12.8-env/bin/python3.12 /build/source/llvm/build/./bin/llvm-lit -sv /build/source/llvm/build/utils/mlgo-utils /build/source/llvm/build/tools/mlir/test /build/source/llvm/build/utils/lit /build/source/llvm/build/test
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv'.
error: 1 dependencies of derivation '/nix/store/m2bldvq70f5h3n81wpamaz48q285yj02-python3.12-triton-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7k3bahdl5458h59jqcmgkpd813ix9ci5-python3.12-whisper-20240930.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vh92idy0my0390p8012wlgz5p2s8zb8c-python3.12-speechrecognition-3.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l8k4b82hj0n5m588ywi66gycwayjla7w-python3.12-markitdown-unstable-2024-12-18.drv' failed to build
```
## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369284
