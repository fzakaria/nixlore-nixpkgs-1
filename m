From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `tests.cc-wrapper.llvmTests.llvmPackages_git.libcxx`
Date: Fri, 06 Sep 2024 23:05:28 +0000
Message-ID: <340213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340213
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log

`compiler-rt-20`
```
compiler-rt> [1/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_fuchsia.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [2/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_netbsd.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [3/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_errno.cpp.o
compiler-rt> FAILED: lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_errno.cpp.o
compiler-rt> /nix/store/qns7sj7rlpjm0aqlk4xbap9dwgd99yab-clang-wrapper-20.0.0-unstable-2024-09-01/bin/clang++ -DHAVE_RPC_XDR_H=0 -I/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/.. -Wall -O3 -DNDEBUG -std=c++17 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -O3 -gline-tables-only -nostdinc++ -Wno-format -fno-rtti -MD -MT lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_errno.cpp.o -MF lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_errno.cpp.o.d -o lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_errno.cpp.o -c /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_errno.cpp
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_errno.cpp:19:10: fatal error: 'errno.h' file not found
compiler-rt>    19 | #include <errno.h>
compiler-rt>       |          ^~~~~~~~~
compiler-rt> 1 error generated.
compiler-rt> [4/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux_s390.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [5/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_mac.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [6/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_freebsd.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [7/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_solaris.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [8/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_linux.cpp.o
compiler-rt> FAILED: lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_linux.cpp.o
compiler-rt> /nix/store/qns7sj7rlpjm0aqlk4xbap9dwgd99yab-clang-wrapper-20.0.0-unstable-2024-09-01/bin/clang++ -DHAVE_RPC_XDR_H=0 -I/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/.. -Wall -O3 -DNDEBUG -std=c++17 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -O3 -gline-tables-only -nostdinc++ -Wno-format -fno-rtti -MD -MT lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_linux.cpp.o -MF lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_linux.cpp.o.d -o lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_linux.cpp.o -c/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_linux.cpp
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_linux.cpp:30:10: fatal error: 'linux/posix_types.h' file not found
compiler-rt>    30 | #include <linux/posix_types.h>
compiler-rt>       |          ^~~~~~~~~~~~~~~~~~~~~
compiler-rt> 1 error generated.
compiler-rt> [9/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_netbsd.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [10/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux.cpp.o
compiler-rt> FAILED: lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux.cpp.o
compiler-rt> /nix/store/qns7sj7rlpjm0aqlk4xbap9dwgd99yab-clang-wrapper-20.0.0-unstable-2024-09-01/bin/clang++ -DHAVE_RPC_XDR_H=0 -I/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/.. -Wall -O3 -DNDEBUG -std=c++17 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -O3 -gline-tables-only -nostdinc++ -Wno-format -fno-rtti -MD -MT lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux.cpp.o -MF lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux.cpp.o.d -o lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux.cpp.o -c /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> In file included from /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp:21:
compiler-rt> In file included from /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_getauxval.h:20:
compiler-rt> /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_glibc_version.h:19:10: fatal error: 'features.h' file not found
compiler-rt>    19 | #include <features.h>
compiler-rt>       |          ^~~~~~~~~~~~
compiler-rt> 1 error generated.
compiler-rt> [11/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_mutex.cpp.o
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> [12/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o
compiler-rt> FAILED: lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o
compiler-rt> /nix/store/qns7sj7rlpjm0aqlk4xbap9dwgd99yab-clang-wrapper-20.0.0-unstable-2024-09-01/bin/clang++ -DHAVE_RPC_XDR_H=0 -I/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/.. -Wall -O3 -DNDEBUG -std=c++17 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -O3 -gline-tables-only -nostdinc++ -Wno-format -fno-rtti -MD -MT lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o -MF lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o.d -o lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o -c/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_posix.cpp
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> In file included from /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_posix.cpp:29:
compiler-rt> /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_glibc_version.h:19:10: fatal error: 'features.h' file not found
compiler-rt>    19 | #include <features.h>
compiler-rt>       |          ^~~~~~~~~~~~
compiler-rt> 1 error generated.
compiler-rt> [13/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_printf.cpp.o
compiler-rt> FAILED: lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_printf.cpp.o
compiler-rt> /nix/store/qns7sj7rlpjm0aqlk4xbap9dwgd99yab-clang-wrapper-20.0.0-unstable-2024-09-01/bin/clang++ -DHAVE_RPC_XDR_H=0 -I/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/.. -Wall -O3 -DNDEBUG -std=c++17 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -O3 -gline-tables-only -nostdinc++ -Wno-format -fno-rtti -MD -MT lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_printf.cpp.o -MF lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_printf.cpp.o.d -o lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_printf.cpp.o -c /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_printf.cpp
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_printf.cpp:20:10: fatal error: 'stdio.h' file not found
compiler-rt>    20 | #include <stdio.h>
compiler-rt>       |          ^~~~~~~~~
compiler-rt> 1 error generated.
compiler-rt> [14/355] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o
compiler-rt> FAILED: lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o
compiler-rt> /nix/store/qns7sj7rlpjm0aqlk4xbap9dwgd99yab-clang-wrapper-20.0.0-unstable-2024-09-01/bin/clang++ -DHAVE_RPC_XDR_H=0 -I/build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/.. -Wall -O3 -DNDEBUG -std=c++17 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -O3 -gline-tables-only -nostdinc++ -Wno-format -fno-rtti -MD -MT lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o -MF lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o.d -o lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o -c /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_posix.cpp
compiler-rt> clang++: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt> /build/compiler-rt-src-20.0.0-unstable-2024-09-01/compiler-rt/lib/sanitizer_common/sanitizer_posix.cpp:25:10: fatal error: 'errno.h' file not found
compiler-rt>    25 | #include <errno.h>
compiler-rt>       |          ^~~~~~~~~
compiler-rt> 1 error generated.
```
### Additional context

Build tree
```
error: 1 dependencies of derivation '/nix/store/8g1zanjccm2w46ggmfz15y803jv4qq8z-clang-wrapper-20.0.0-unstable-2024-09-01.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ia286s9nlg898h77pk3m3hx12qf78n7-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4b131sw191r0dvgd7xw04r5xp7xzi1dw-libcxx-20.0.0-unstable-2024-09-01.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qwjlg9hzb4sxlwd81vnf9dkzg6jlxd6y-clang-wrapper-20.0.0-unstable-2024-09-01.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kicp5a1l17zpy6g7hpr4m17z96d8prhh-stdenv-linux.drv' failed to build
error: 2 dependencies of derivation '/nix/store/q69ngh36n43pj79y9887zmb7hkwq5qfz-cc-wrapper-test-clang-libcxx-20.0.0-unstable-2024-09-01.drv' failed to build
error: 2 dependencies of derivation '/nix/store/n52jpxsbdywmfzhap9i5a7gjj2ljf967-cc-wrapper-supported.drv' failed to build
```
### Notify maintainers
@dtzWill
@Ericson2314
@lovek323
@alyssais
@RossComputerGuy
@rrbutani
@sternenseemann

### Metadata
5a24308c384447887fe59453dd23b5cb09079593

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340213
