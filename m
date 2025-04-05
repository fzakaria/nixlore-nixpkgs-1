From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 5.0.5 -> 5.0.6
Date: Sat, 05 Apr 2025 13:57:39 +0000
Message-ID: <396330.c2780736507@nixpkgs.nixlore.dev>
In-Reply-To: <396330@nixpkgs.nixlore.dev>
References: <396330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396330#issuecomment-2780736507
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 396330`

---
### `x86_64-linux`

  :x: 87 packages failed to build:

- OVMFFull
- OVMFFull.fd
- adenum
- apkleaks
- apkleaks.dist
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- cutter
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- cutterPlugins.rz-ghidra
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- exo
- exo.dist
- grap
- iaito
- imhex
- jadx
- kata-runtime
- libguestfs
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- pwntools (python312Packages.pwntools)
- pwntools.dist (python312Packages.pwntools.dist)
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python313Packages.cot
- python313Packages.cot.dist
- python313Packages.guestfs
- python313Packages.guestfs.dist
- python313Packages.pwntools
- python313Packages.pwntools.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rehex
- rizinPlugins.rz-ghidra
- solo5
- solo5.debug
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- tracy (tracy-wayland)
- tracy-glfw
- vagrant
- virt-v2v
- vmctl

  :white_check_mark: 57 packages built:

- bloaty
- boomerang
- capstone
- edl
- edl.dist
- gef
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.capstone
- python312Packages.capstone.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.malduck
- python312Packages.malduck.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- ropgadget (python312Packages.ropgadget)
- ropgadget.dist (python312Packages.ropgadget.dist)
- python312Packages.ropper
- python312Packages.ropper.dist
- python312Packages.telfhash
- python312Packages.telfhash.dist
- python312Packages.unicorn
- python312Packages.unicorn.dist
- python313Packages.capstone
- python313Packages.capstone.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.malduck
- python313Packages.malduck.dist
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python313Packages.ropgadget
- python313Packages.ropgadget.dist
- python313Packages.ropper
- python313Packages.ropper.dist
- python313Packages.telfhash
- python313Packages.telfhash.dist
- python313Packages.unicorn
- python313Packages.unicorn.dist
- quark-engine
- quark-engine.dist
- radare2
- rizin
- uftrace
- uftraceFull
- volatility3
- volatility3.dist
- wcc
