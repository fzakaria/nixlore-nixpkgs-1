From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpeg2png: init at 1.02
Date: Thu, 29 May 2025 16:16:24 +0000
Message-ID: <411817.c2919905594@nixpkgs.nixlore.dev>
In-Reply-To: <411817@nixpkgs.nixlore.dev>
References: <411817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411817#issuecomment-2919905594
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411817`

Logs: https://github.com/jwillikers/nixpkgs-review-gha/actions/runs/15328275753

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- jpeg2png

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- jpeg2png

---

Error logs: `aarch64-linux`

jpeg2png
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1ivqv6spsq9rxb4wl2sz3nlhcnkaxzir-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash SIMD=0
gcc -MP -MMD jpeg2png.c -c -o jpeg2png.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp -Wall -Wextra -Winline -Wshadow
gcc: error: unrecognized command-line option '-msse2'
gcc: error: unrecognized command-line option '-mfpmath=sse'
make: *** [Makefile:161: jpeg2png.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- jpeg2png

---

Error logs: `x86_64-darwin`

jpeg2png
<pre>1 warning generated.
clang -MP -MMD progressbar.c -c -o progressbar.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -Wall -Wextra -Winline -Wshadow
clang -MP -MMD fp_exceptions.c -c -o fp_exceptions.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -Wall -Wextra -Winline -Wshadow
fp_exceptions.c:9:26: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
    9 | void enable_fp_exceptions() {
      |                          ^
      |                           void
1 warning generated.
clang gopt/gopt.c -c -o gopt/gopt.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -w
clang -MP -MMD ooura/dct.c -c -o ooura/dct.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -Wall -Wextra -Winline -Wshadow
In file included from ooura/dct.c:18:
ooura/../utils.h:11:23: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
   11 | void die_message_start();
      |                       ^
      |                        void
1 warning generated.
clang jpeg2png.o utils.o jpeg.o png.o box.o compute.o logger.o progressbar.o fp_exceptions.o gopt/gopt.o ooura/dct.o  -o jpeg2png -fopenmp=libomp -fopenmp -ljpeg -lpng -lm -lz -ljpeg -lpng -lm -lz -lpsapi
ld: library not found for -lpsapi
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:153: jpeg2png] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- jpeg2png

---

Error logs: `aarch64-darwin`

jpeg2png
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1ivqv6spsq9rxb4wl2sz3nlhcnkaxzir-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash SIMD=0
clang -MP -MMD jpeg2png.c -c -o jpeg2png.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -Wall -Wextra -Winline -Wshadow
clang: error: unsupported option '-msse2' for target 'arm64-apple-darwin'
make: *** [Makefile:161: jpeg2png.o] Error 1</pre>
