From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix missing 'passwd' executable
Date: Sat, 04 Jan 2025 20:31:24 +0000
Message-ID: <370546.c2571404469@nixpkgs.nixlore.dev>
In-Reply-To: <370546@nixpkgs.nixlore.dev>
References: <370546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370546#issuecomment-2571404469
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370546`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ocamlPackages.ocaml-freestanding

  :x: 11 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- vagrant

  :white_check_mark: 48 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- garble
- guestfs-tools
- kata-runtime
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python313Packages.cot
- python313Packages.cot.dist
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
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
- solo5
- solo5.debug
- virt-v2v
- vmctl
