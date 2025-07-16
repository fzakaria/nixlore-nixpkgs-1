From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Wed, 16 Jul 2025 01:44:07 +0000
Message-ID: <402555.c3076447856@nixpkgs.nixlore.dev>
In-Reply-To: <402555@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#issuecomment-3076447856
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402555`

Logs: https://github.com/awwpotato/nixpkgs-review-gha/actions/runs/16308255883

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kraken2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kraken2

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kraken2

---

Error logs: `x86_64-darwin`

kraken2
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/wpm185cm7754fvdcxlw1j5k2c4h2pb5a-bash-5.2p37/bin/bash
make -C src all
make[1]: Entering directory '/nix/build/nix-build-kraken2-2.1.5.drv-0/source/src'
clang++ -fopenmp -Wall -std=c++11 -O3 -DLINEAR_PROBING   -c -o estimate_capacity.o estimate_capacity.cc
In file included from estimate_capacity.cc:7:
In file included from ./kraken2_headers.h:30:
./omp_hack.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.
make[1]: *** [<builtin>: estimate_capacity.o] Error 1
make[1]: Leaving directory '/nix/build/nix-build-kraken2-2.1.5.drv-0/source/src'
make: *** [Makefile:12: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kraken2

---

Error logs: `aarch64-darwin`

kraken2
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/jg93ssisp2ybs513p4xx5277bq7vdcxb-bash-5.2p37/bin/bash
make -C src all
make[1]: Entering directory '/nix/build/nix-build-kraken2-2.1.5.drv-0/source/src'
clang++ -fopenmp -Wall -std=c++11 -O3 -DLINEAR_PROBING   -c -o estimate_capacity.o estimate_capacity.cc
In file included from estimate_capacity.cc:7:
In file included from ./kraken2_headers.h:30:
./omp_hack.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.
make[1]: *** [<builtin>: estimate_capacity.o] Error 1
make[1]: Leaving directory '/nix/build/nix-build-kraken2-2.1.5.drv-0/source/src'
make: *** [Makefile:12: all] Error 2</pre>
