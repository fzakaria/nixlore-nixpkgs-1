From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.yojson: 2.2.0 -> 2.2.1
Date: Tue, 25 Jun 2024 13:58:58 +0000
Message-ID: <318126.r2138766767@nixpkgs.nixlore.dev>
In-Reply-To: <318126@nixpkgs.nixlore.dev>
References: <318126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318126#pullrequestreview-2138766767
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like unproblematic changes and everythings builds fine.

87 packages built:
abella acgtk alt-ergo beluga cmdstan coccinelle comby coqPackages.coq-elpi coqPackages.coq-lsp coqPackages.hierarchy-builder coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathcomp-classical coqPackages.mathcomp-infotheo coqPackages.serapi coqPackages.vscoq-language-server cvehound cvehound.dist docfd dune-release easycrypt eff framac fstar gnatprove gnat13Packages.gnatprove google-drive-ocamlfuse gradescope-submit haxe haxePackages.format haxePackages.heaps haxePackages.hlopenal haxePackages.hlsdl hxcpp haxePackages.hxcs haxePackages.hxjava haxePackages.hxnodejs_4 hol_light iprover jackline jasmin-compiler jasmin-compiler.bin jasmin-compiler.lib ledit libbap ligo linuxKernel.packages.linux_4_19.drbd linuxPackages_4_19_hardened.drbd linuxKernel.packages.linux_5_10.drbd linuxPackages_5_10_hardened.drbd linuxKernel.packages.linux_5_15.drbd linuxPackages_5_15_hardened.drbd linuxKernel.packages.linux_5_4.drbd linuxPackages_5_4_hardened.drbd linuxKernel.packages.linux_6_1.drbd linuxPackages_6_1_hardened.drbd linuxPackages.drbd linuxPackages_hardened.drbd linuxPackages-libre.drbd linuxPackages_xanmod.drbd liquidsoap msat opam-publish opam2json orpie prooftree python311Packages.bap python311Packages.bap.dist python311Packages.cmdstanpy python311Packages.cmdstanpy.dist python311Packages.prophet python311Packages.prophet.dist python312Packages.bap python312Packages.bap.dist python312Packages.cmdstanpy python312Packages.cmdstanpy.dist python312Packages.prophet python312Packages.prophet.dist reason sail-riscv-rv32 sail-riscv-rv64 soupault stanc stog wayland-proxy-virtwl why3 why3.dev

Result of `nixpkgs-review pr 318126` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_8.drbd
- linuxKernel.packages.linux_6_8_hardened.drbd
- linuxKernel.packages.linux_6_9.drbd
- linuxKernel.packages.linux_6_9_hardened.drbd
- linuxKernel.packages.linux_latest_libre.drbd
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxKernel.packages.linux_zen.drbd
- linuxPackages_6_8_hardened.drbd
- linuxPackages_6_9_hardened.drbd
- linuxPackages_latest-libre.drbd
- linuxPackages_latest.drbd
- linuxPackages_lqx.drbd
- linuxPackages_xanmod_latest.drbd
- linuxPackages_xanmod_stable.drbd
- linuxPackages_zen.drbd

  87 packages built:

- abella
- acgtk
- alt-ergo
- beluga
- cmdstan
- coccinelle
- comby
- coqPackages.coq-elpi
- coqPackages.coq-lsp
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-classical
- coqPackages.mathcomp-infotheo
- coqPackages.serapi
- coqPackages.vscoq-language-server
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
- google-drive-ocamlfuse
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
- iprover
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
- msat
- opam-publish
- opam2json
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
- soupault
- stanc
- stog
- wayland-proxy-virtwl
- why3
- why3.dev

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
