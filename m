From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.sedlex:_3.3_=E2=86=92_3.4?=
Date: Mon, 07 Apr 2025 10:38:15 +0000
Message-ID: <396734.c2782875201@nixpkgs.nixlore.dev>
In-Reply-To: <396734@nixpkgs.nixlore.dev>
References: <396734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396734#issuecomment-2782875201
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 396734`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/14303671555

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.drbd
- linuxPackages_5_4_hardened.drbd

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_6_13.drbd
- linuxPackages_6_13_hardened.drbd (linuxKernel.packages.linux_6_13_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_14.drbd)
- linuxPackages_ham.drbd (linuxKernel.packages.linux_ham.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

  :white_check_mark: 60 packages built:

- acgtk
- alt-ergo
- alt-ergo.bin
- beluga
- coccinelle
- comby
- cvehound
- cvehound.dist
- docfd
- dune-release
- easycrypt
- eff
- flow
- framac
- fstar
- gclient2nix
- gradescope-submit
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hol_light
- jackline
- ledit
- libbap
- ligo
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_12_hardened.drbd)
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_6_6_hardened.drbd (linuxKernel.packages.linux_6_6_hardened.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- liquidsoap
- opam-publish
- orpie
- prooftree
- python312Packages.bap
- python312Packages.bap.dist
- python313Packages.bap
- python313Packages.bap.dist
- rtop
- sail-riscv
- satyrographos
- soupault
- stog
- wayland-proxy-virtwl
- why3
- why3.dev

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.drbd
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_xanmod.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxKernel.packages.linux_zen.drbd
- linuxPackages_5_4_hardened.drbd
- linuxPackages_lqx.drbd
- linuxPackages_xanmod.drbd
- linuxPackages_xanmod_latest.drbd
- linuxPackages_xanmod_stable.drbd
- linuxPackages_zen.drbd

  :x: 9 packages failed to build:

- fstar
- gradescope-submit
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_13.drbd
- linuxPackages_6_13_hardened.drbd (linuxKernel.packages.linux_6_13_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_14.drbd)
- linuxPackages_ham.drbd (linuxKernel.packages.linux_ham.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)
- satyrographos

  :white_check_mark: 55 packages built:

- acgtk
- alt-ergo
- alt-ergo.bin
- beluga
- coccinelle
- comby
- cvehound
- cvehound.dist
- docfd
- dune-release
- easycrypt
- eff
- flow
- framac
- gclient2nix
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hol_light
- jackline
- ledit
- libbap
- ligo
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_12_hardened.drbd)
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_6_6_hardened.drbd (linuxKernel.packages.linux_6_6_hardened.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- liquidsoap
- opam-publish
- orpie
- prooftree
- python312Packages.bap
- python312Packages.bap.dist
- python313Packages.bap
- python313Packages.bap.dist
- rtop
- sail-riscv
- soupault
- stog
- wayland-proxy-virtwl
- why3
- why3.dev

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- acgtk

  :white_check_mark: 44 packages built:

- alt-ergo
- alt-ergo.bin
- beluga
- coccinelle
- comby
- cvehound
- cvehound.dist
- docfd
- dune-release
- easycrypt
- eff
- flow
- framac
- fstar
- gclient2nix
- gradescope-submit
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hol_light
- jackline
- ledit
- libbap
- ligo
- opam-publish
- orpie
- prooftree
- python312Packages.bap
- python312Packages.bap.dist
- python313Packages.bap
- python313Packages.bap.dist
- rtop
- sail-riscv
- satyrographos
- soupault
- stog
- why3
- why3.dev

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- acgtk
- comby
- framac
- gradescope-submit
- jackline
- ligo
- opam-publish
- stog

  :white_check_mark: 37 packages built:

- alt-ergo
- alt-ergo.bin
- beluga
- coccinelle
- cvehound
- cvehound.dist
- docfd
- dune-release
- easycrypt
- eff
- flow
- fstar
- gclient2nix
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hol_light
- ledit
- libbap
- orpie
- prooftree
- python312Packages.bap
- python312Packages.bap.dist
- python313Packages.bap
- python313Packages.bap.dist
- rtop
- sail-riscv
- satyrographos
- soupault
- why3
- why3.dev
