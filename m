From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python3Packages.numpy_2` cross build
Date: Mon, 23 Dec 2024 07:57:38 +0000
Message-ID: <367574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367574
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build pkgsCross.aarch64-multiplatform.python312Packages.numpy_2 on Linux x64 (on staging-next)

## Build log

Build Log
```
Checking for function "backtrace" : YES
Checking for function "madvise" : YES
Has header "features.h" : YES
Has header "xlocale.h" : NO
Has header "dlfcn.h" : YES
Has header "execinfo.h" : YES
Has header "libunwind.h" : NO
Has header "sys/mman.h" : YES
Checking for function "strtold_l" : YES
Compiler for C supports arguments -O3: YES

../numpy/_core/meson.build:408:46: ERROR: Can not run test applications in this cross environment.

A full log can be found at /build/numpy-2.2.0/.mesonpy-6f5qrf84/meson-logs/meson-log.txt
```
## Additional context

Problem is this: https://github.com/numpy/numpy/blob/v2.2.0/numpy/_core/meson.build#L401-L492

## Metadata

## Notify maintainers

@doronbehar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367574
