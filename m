From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sat, 14 Jun 2025 18:26:21 +0000
Message-ID: <390150.c2972969832@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-2972969832
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390150`
Commit: `efc2e45884cd464599ff13d276046d747670ef45`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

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
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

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
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- ioq3-scion
- mumble
- poco
- poco.dev

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 3 packages built:

- mumble
- poco
- poco.dev

---

Error logs: `x86_64-darwin`

poco
<pre>testIndex:

!!!FAILURES!!!
Runs: 842   Failures: 1   Errors: 0

There was 1 failure:
 1: CppUnit::TestCaller<PriorityEventTest>.testExpireReRegister
    "_count == 3"
    in "/tmp/nix-build-poco-1.14.1.drv-1/source/Foundation/testsuite/src/PriorityEventTest.cpp", line 365

92% tests passed, 1 tests failed out of 12

Total Test time (real) = 213.64 sec

The following tests FAILED:
          1 - Foundation (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
