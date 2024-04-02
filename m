From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: expose and enable va-api option by default
Date: Tue, 02 Apr 2024 11:52:42 +0000
Message-ID: <300899.c2031840156@nixpkgs.nixlore.dev>
In-Reply-To: <300899@nixpkgs.nixlore.dev>
References: <300899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300899#issuecomment-2031840156
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300899` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ocamlPackages.ocaml-freestanding

  5 packages failed to build:

- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- python312Packages.cot
- python312Packages.cot.dist

  67 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python311Packages.cot)
- cot.dist (python311Packages.cot.dist)
- crosvm
- crosvm.debug
- diffoscope
- diffoscope.dist
- diffoscope.man
- guestfs-tools
- libguestfs
- libguestfs-with-appliance
- lima
- lima-bin
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1_hardened.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxKernel.packages.linux_6_7.virtualbox
- linuxKernel.packages.linux_6_7_hardened.virtualbox
- linuxKernel.packages.linux_6_8.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_zen.virtualbox
- lxd
- multipass
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- qemu
- qemu.debug
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.ga
- qtemu
- quickemu
- solo5
- solo5.debug
- vagrant
- virglrenderer
- virglrenderer.debug
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
