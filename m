From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sun, 13 Jul 2025 20:24:09 +0000
Message-ID: <390150.c3067282429@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-3067282429
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390150`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16252373079

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 16 packages built:

- collabora-online
- craftos-pc
- ioq3-scion
- ioquake3
- multipass
- mumble
- mumble_overlay
- murmur
- poco
- poco.dev
- pothos
- projectm-sdl-cpp
- quake3demo
- quake3demo-hires
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 14 packages built:

- collabora-online
- craftos-pc
- ioq3-scion
- ioquake3
- mumble
- murmur
- poco
- poco.dev
- pothos
- projectm-sdl-cpp
- quake3demo
- quake3demo-hires
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc

---
### `x86_64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- ioq3-scion
- ioquake3
- mumble
- poco
- poco.dev
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---

Error logs: `x86_64-darwin`

poco
<pre>testIndex:

!!!FAILURES!!!
Runs: 839   Failures: 1   Errors: 0

There was 1 failure:
 1: CppUnit::TestCaller<UniqueExpireLRUCacheTest>.testExpireN
    "aCache.has(3)"
    in "/nix/build/nix-build-poco-1.14.1.drv-0/source/Foundation/testsuite/src/UniqueExpireLRUCacheTest.cpp", line 135

92% tests passed, 1 tests failed out of 12

Total Test time (real) = 290.91 sec

The following tests FAILED:
	  1 - Foundation (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- ioq3-scion
- ioquake3
- mumble
- poco
- poco.dev
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---

Error logs: `aarch64-darwin`

poco
<pre>testIndex:

!!!FAILURES!!!
Runs: 839   Failures: 1   Errors: 0

There was 1 failure:
 1: CppUnit::TestCaller<UniqueExpireLRUCacheTest>.testExpireN
    "aCache.has(1)"
    in "/nix/build/nix-build-poco-1.14.1.drv-0/source/Foundation/testsuite/src/UniqueExpireLRUCacheTest.cpp", line 126

92% tests passed, 1 tests failed out of 12

Total Test time (real) = 260.48 sec

The following tests FAILED:
	  1 - Foundation (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
