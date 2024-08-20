From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 5.0.1 -> 5.0.3
Date: Tue, 20 Aug 2024 16:22:47 +0000
Message-ID: <334145.c2299259186@nixpkgs.nixlore.dev>
In-Reply-To: <334145@nixpkgs.nixlore.dev>
References: <334145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334145#issuecomment-2299259186
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334145` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- OVMFFull
- OVMFFull.fd
- adenum
- cot
- cot.dist
- cutter
- cutterPlugins.rz-ghidra
- edl
- edl.dist
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python312Packages.cot
- python312Packages.cot.dist
- quickemu

  73 packages failed to build:

- appvm
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- ocamlPackages.ocaml_libvirt
- pwntools (python312Packages.pwntools)
- pwntools.dist (python312Packages.pwntools.dist)
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python311Packages.capstone
- python311Packages.capstone.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.malduck
- python311Packages.malduck.dist
- python311Packages.pwndbg
- python311Packages.pwndbg.dist
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.ropgadget
- python311Packages.ropgadget.dist
- python311Packages.ropper
- python311Packages.ropper.dist
- python311Packages.telfhash
- python311Packages.telfhash.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.capstone
- python312Packages.capstone.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.malduck
- python312Packages.malduck.dist
- python312Packages.pwndbg
- python312Packages.pwndbg.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- ropgadget (python312Packages.ropgadget)
- ropgadget.dist (python312Packages.ropgadget.dist)
- python312Packages.ropper
- python312Packages.ropper.dist
- python312Packages.telfhash
- python312Packages.telfhash.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- sbclPackages.capstone
- sbclPackages.gtirb-capstone
- virt-manager
- virt-manager.dist
- virt-viewer
- volatility3
- volatility3.dist

  31 packages built:

- apkleaks
- apkleaks.dist
- bloaty
- boomerang
- capstone
- colima
- cutterPlugins.jsdec
- diffoscope
- diffoscope.dist
- diffoscope.man
- jadx
- lima
- lima-bin
- out-of-tree
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.r2pipe
- python311Packages.r2pipe.dist
- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- qemu
- qemu_full
- qemu_kvm
- qemu_test
- quark-engine
- quark-engine.dist
- radare2
- rehex
- rizin
- rizinPlugins.rz-ghidra
- tracy (tracy-x11)
