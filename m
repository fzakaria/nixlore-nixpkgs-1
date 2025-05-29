From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpeg2png: init at 1.02
Date: Thu, 29 May 2025 14:41:59 +0000
Message-ID: <411817.c2919622587@nixpkgs.nixlore.dev>
In-Reply-To: <411817@nixpkgs.nixlore.dev>
References: <411817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411817#issuecomment-2919622587
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411817`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15326352294

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i215bij4k3ndxm3gzljwxmfhf5ych7fx-jpeg2png-1.02
```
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
build flags: SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash
gcc -MP -MMD jpeg2png.c -c -o jpeg2png.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp -Wall -Wextra -Winline -Wshadow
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
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1ivqv6spsq9rxb4wl2sz3nlhcnkaxzir-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash
clang -MP -MMD jpeg2png.c -c -o jpeg2png.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -Wall -Wextra -Winline -Wshadow
jpeg2png.c:6:10: fatal error: 'omp.h' file not found
    6 | #include <omp.h>
      |          ^~~~~~~
1 error generated.
make: *** [Makefile:161: jpeg2png.o] Error 1</pre>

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
build flags: SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash
clang -MP -MMD jpeg2png.c -c -o jpeg2png.o -std=c11 -pedantic -msse2 -mfpmath=sse -g -DBUILTIN_UNREACHABLE -DBUILTIN_ASSUME_ALIGNED -DATTRIBUTE_UNUSED -ffp-contract=off -DUSE_SIMD -O3 -DNDEBUG -D_POSIX_C_SOURCE=200112 -fopenmp=libomp -fopenmp -Wall -Wextra -Winline -Wshadow
clang: error: unsupported option '-msse2' for target 'arm64-apple-darwin'
make: *** [Makefile:161: jpeg2png.o] Error 1</pre>
