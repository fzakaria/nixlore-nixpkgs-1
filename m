From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Tue, 08 Jul 2025 15:26:55 +0000
Message-ID: <390431.c3049402516@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-3049402516
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390431`
Commit: `deac75b41335d186e7d5c4140a0e00f0784cf8bd`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vmaware

---

Error logs: `x86_64-darwin`

vmaware
<pre>[1/2] Building CXX object CMakeFiles/vmaware.dir/src/cli.cpp.o
FAILED: CMakeFiles/vmaware.dir/src/cli.cpp.o
/nix/store/cpjrfk28hkjl7qxxamsc0v9sndj41wc1-clang-wrapper-19.1.7/bin/clang++ -D__VMAWARE_RELEASE__  -Wextra -Wall -Wextra -Wconversion -Wdouble-promotion -Wno-unused-parameter -Wno-unused-function -Wno-sign-conversion -g0 -O2 -march=native -mtune=native -O3 -DNDEBUG -std=c++20 -isysroot /nix/store/sjhayh3763d02l76flkf2smzkwkjsfpq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -MD -MT CMakeFiles/vmaware.dir/src/cli.cpp.o -MF CMakeFiles/vmaware.dir/src/cli.cpp.o.d -o CMakeFiles/vmaware.dir/src/cli.cpp.o -c /tmp/nix-build-vmaware-2.4.1.drv-0/source/src/cli.cpp
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /tmp/nix-build-vmaware-2.4.1.drv-0/source/src/cli.cpp:49:
/tmp/nix-build-vmaware-2.4.1.drv-0/source/src/vmaware.hpp:754:13: error: use of undeclared identifier '__cpuid_count'
  754 |             __cpuid_count(a_leaf, c_leaf, a, b, c, d);
      |             ^
/tmp/nix-build-vmaware-2.4.1.drv-0/source/src/vmaware.hpp:775:13: error: use of undeclared identifier '__cpuid_count'
  775 |             __cpuid_count(a_leaf, c_leaf, x[0], x[1], x[2], x[3]);
      |             ^
/tmp/nix-build-vmaware-2.4.1.drv-0/source/src/vmaware.hpp:1509:27: warning: unused variable 'GB' [-Wunused-variable]
 1509 |             constexpr u64 GB = 1024ull * 1024 * 1024;
      |                           ^~
/tmp/nix-build-vmaware-2.4.1.drv-0/source/src/vmaware.hpp:1510:27: warning: unused variable 'U16_MAX' [-Wunused-variable]
 1510 |             constexpr u64 U16_MAX = 65535;
      |                           ^~~~~~~
2 warnings and 2 errors generated.
ninja: build stopped: subcommand failed.</pre>
