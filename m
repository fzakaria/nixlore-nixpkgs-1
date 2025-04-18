From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OCaml: default to version 5.3
Date: Fri, 18 Apr 2025 22:58:36 +0000
Message-ID: <397478.c2816323722@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478#issuecomment-2816323722
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397478`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.drbd
- linuxPackages_5_4_hardened.drbd
- qubes-core-vchan-xen

  :x: 22 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- gnat14Packages.gnatprove
- htcondor
- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_6_13.drbd
- linuxPackages_6_13_hardened.drbd (linuxKernel.packages.linux_6_13_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_14.drbd)
- linuxPackages_ham.drbd (linuxKernel.packages.linux_ham.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd ,linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- python313Packages.guestfs
- python313Packages.guestfs.dist
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- sgx-psw
- usync

  :white_check_mark: 242 packages built:

- acgtk
- advi
- alt-ergo
- alt-ergo.bin
- anders
- appvm
- beluga
- bibtex2html
- caper
- cmdstan
- coccinelle
- collectd
- comby
- compcert
- compcert.doc
- compcert.lib
- compcert.man
- coq2html
- coqPackages.QuickChick
- coqPackages.autosubst
- coqPackages.coq-elpi
- coqPackages.coqeal
- coqPackages.coquelicot
- coqPackages.deriving
- coqPackages.equations
- coqPackages.extructures
- coqPackages.fourcolor
- coqPackages.gaia
- coqPackages.hierarchy-builder
- coqPackages.jasmin
- coqPackages.mathcomp
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-character
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-solvable
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.mathcomp-tarjan
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.metacoq
- coqPackages.metacoq-common
- coqPackages.metacoq-erasure
- coqPackages.metacoq-erasure-plugin
- coqPackages.metacoq-pcuic
- coqPackages.metacoq-quotation
- coqPackages.metacoq-safechecker
- coqPackages.metacoq-safechecker-plugin
- coqPackages.metacoq-template-coq
- coqPackages.metacoq-template-pcuic
- coqPackages.metacoq-translations
- coqPackages.metacoq-utils
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.reglang
- cryptoverif
- csvtool
- cvehound
- cvehound.dist
- distrobuilder
- docfd
- docker-machine-kvm2
- dot-merlin-reader
- dune-release
- dune_2
- dune_3
- easycrypt
- eff
- fdroidserver
- fdroidserver.dist
- flow
- framac
- fstar
- glsurf
- gnat12Packages.gnatprove
- gnatprove (gnatPackages.gnatprove)
- gnome-boxes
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
- haxe_4_0
- haxe_4_1
- headache
- heptagon
- hevea
- hivex
- hol_light
- ikos
- iprover
- jackline
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- kdePackages.kalzium
- kdePackages.kalzium.debug
- kdePackages.kalzium.dev
- kdePackages.kalzium.devtools
- ledit
- libbap
- libguestfs
- libguestfs.guestfsd
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- ligo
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
- llpp
- merge-fmt
- mgmt
- minikube
- mopsa (mopsa.bin)
- msat
- multipass
- obelisk
- obuild
- ocaml
- ocaml-crunch (ocaml-crunch.bin ,ocaml-crunch.lib)
- ocaml-top
- ocamlformat (ocamlformat_0_27_0)
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocsigen-i18n
- odig
- omake
- opaline
- opam
- opam-installer
- opam-publish
- opam.installer
- opam2json
- orpie
- ott
- patdiff
- pdfsandwich
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- prooftree
- proverif
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- xen (python312Packages.xen)
- xen.boot (python312Packages.xen.boot)
- xen.dev (python312Packages.xen.dev)
- xen.doc (python312Packages.xen.doc)
- xen.man (python312Packages.xen.man)
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- python313Packages.xen
- python313Packages.xen.boot
- python313Packages.xen.dev
- python313Packages.xen.doc
- python313Packages.xen.man
- reason
- rescript-language-server
- rocqPackages.rocq-elpi
- rtop
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sail-riscv
- satyrographos
- satysfi
- sawjap
- sgx-sdk
- sgx-ssl
- soupault
- spatial-shell
- stanc
- stog
- tatl
- unison
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- vscode-extensions.chenglou92.rescript-vscode
- wasm
- wayland-proxy-virtwl
- why3
- why3.dev
- wyrd
- xen-guest-agent
