From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 23 Jun 2025 00:19:21 +0000
Message-ID: <415184.c2994562514@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-2994562514
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415184`
Commit: `b76ef2e70b323425e0385714e6088f2ebd44d330`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 6 packages failed to build:

- libtensorflow (libtensorflow.python)
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- tests.pkg-config.defaultPkgConfigPackages.tensorflow

  :white_check_mark: 13 packages built:

- python312Packages.cypari
- python312Packages.cypari.dist
- python312Packages.snappy
- python312Packages.snappy.dist
- python312Packages.tkinter-gl
- python312Packages.tkinter-gl.dist
- python313Packages.cypari
- python313Packages.cypari.dist
- python313Packages.snappy
- python313Packages.snappy.dist
- python313Packages.tkinter-gl
- python313Packages.tkinter-gl.dist
- tkgl

---

Error logs: `x86_64-linux`

libtensorflow
<pre>[136 / 4,119] Compiling llvm/utils/TableGen/CodeGenDAGPatterns.cpp [for host]; 96s local ... (12 actions running)
[154 / 4,119] Compiling llvm/utils/TableGen/GlobalISelEmitter.cpp [for host]; 78s local ... (12 actions running)
[170 / 4,119] Compiling llvm/utils/TableGen/GlobalISelEmitter.cpp [for host]; 100s local ... (12 actions running)
[195 / 4,119] Compiling llvm/utils/TableGen/GlobalISelEmitter.cpp [for host]; 124s local ... (12 actions running)
[238 / 4,119] Compiling llvm/utils/TableGen/GlobalISelEmitter.cpp [for host]; 153s local ... (12 actions running)
[290 / 4,119] Compiling llvm/utils/TableGen/SubtargetEmitter.cpp [for host]; 15s local ... (12 actions running)
[356 / 4,341] Compiling llvm/lib/Support/VirtualFileSystem.cpp; 12s local ... (12 actions running)
[514 / 4,341] Compiling llvm/lib/TableGen/Record.cpp; 4s local ... (12 actions running)
[1,378 / 5,616] Compiling mlir/lib/Dialect/PDL/IR/PDL.cpp; 10s local ... (12 actions running)
[1,692 / 5,616] Compiling mlir/lib/IR/BuiltinAttributes.cpp; 13s local ... (12 actions running)
ERROR: /build/source/tensorflow/tsl/platform/default/BUILD:316:11: Compiling tensorflow/tsl/platform/default/port.cc [for host] failed: (Exit 1): gcc failed: error executing command /nix/store/nfjwblkpi5nfrfkym3yxfd5bp85rnwbk-gcc-wrapper-12.4.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 ... (remaining 63 arguments skipped)
tensorflow/tsl/platform/default/port.cc:41:10: fatal error: snappy.h: No such file or directory
   41 | #include "snappy.h"
      |          ^~~~~~~~~~
compilation terminated.
INFO: Elapsed time: 493.730s, Critical Path: 229.88s
INFO: 2000 processes: 534 internal, 1466 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
</pre>
