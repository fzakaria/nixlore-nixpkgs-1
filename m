From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Sat, 11 May 2024 10:10:41 +0000
Message-ID: <310112.c2105662946@nixpkgs.nixlore.dev>
In-Reply-To: <310112@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#issuecomment-2105662946
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310112` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_8.drbd
- linuxKernel.packages.linux_latest_libre.drbd
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxKernel.packages.linux_zen.drbd
- linuxPackages_latest-libre.drbd
- linuxPackages_latest.drbd
- linuxPackages_lqx.drbd
- linuxPackages_xanmod_latest.drbd
- linuxPackages_xanmod_stable.drbd
- linuxPackages_zen.drbd

  95 packages built:

- abella
- acgtk
- alt-ergo
- anders
- beluga
- cmdstan
- coccinelle
- comby
- compcert (coqPackages.compcert)
- compcert.doc (coqPackages.compcert.doc)
- compcert.lib (coqPackages.compcert.lib)
- compcert.man (coqPackages.compcert.man)
- coqPackages.VST
- coqPackages.coq-elpi
- coqPackages.coq-lsp
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-classical
- coqPackages.mathcomp-infotheo
- coqPackages.vcfloat
- cvehound
- cvehound.dist
- docfd
- dune-release
- easycrypt
- eff
- framac
- fstar
- gnatprove (gnatPackages.gnatprove)
- gnat13Packages.gnatprove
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
- heptagon
- jackline
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ledit
- libbap
- ligo
- linuxKernel.packages.linux_4_19.drbd
- linuxPackages_4_19_hardened.drbd (linuxKernel.packages.linux_4_19_hardened.drbd)
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_5_4.drbd
- linuxPackages_5_4_hardened.drbd (linuxKernel.packages.linux_5_4_hardened.drbd)
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxPackages.drbd (linuxKernel.packages.linux_6_6.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_6_hardened.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- liquidsoap
- obelisk
- ocamlformat (ocamlformat_0_26_1)
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- opam-publish
- orpie
- prooftree
- python311Packages.bap
- python311Packages.bap.dist
- python311Packages.cmdstanpy
- python311Packages.cmdstanpy.dist
- python311Packages.prophet
- python311Packages.prophet.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- reason
- sail-riscv-rv32
- sail-riscv-rv64
- satysfi
- soupault
- stanc
- stog
- wayland-proxy-virtwl
- why3
- why3.dev
