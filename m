From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_easycrypt:_2024.01_=E2=86=92_2024.09?=
Date: Wed, 02 Oct 2024 20:30:04 +0000
Message-ID: <345928.c2389641541@nixpkgs.nixlore.dev>
In-Reply-To: <345928@nixpkgs.nixlore.dev>
References: <345928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345928#issuecomment-2389641541
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 345928` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- easycrypt
```
error: builder for '/nix/store/ps2lx3kyf38g22vvfn34d22pv8v791a0-easycrypt-2024.09.drv' failed with exit code 2;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/6f00w85dwqv0394b4icry0brq7jk5gpk-source
       > source root is source
       > Running phase: patchPhase
       > substituteStream() in derivation easycrypt-2024.09: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'dune-project')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin/bash
       > rm -f src/ec.exe ec.native
       > dune build
       > File "src/dune", line 22, characters 7-9:
       > 22 |  (name ec)
       >             ^^
       > Error: Program codesign not found in the tree or in PATH
       > Hint: codesign should be part of the macOS installation
       > make: *** [Makefile:32: build] Error 1
       For full logs, run 'nix log /nix/store/ps2lx3kyf38g22vvfn34d22pv8v791a0-easycrypt-2024.09.drv'.
error: 1 dependencies of derivation '/nix/store/fpcxkcj1x2kq3pdxvycik2whqvb7hhyk-review-shell.drv' failed to build
```
  1 package built:

- easycrypt-runtest
