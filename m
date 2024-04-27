From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.2 -> 8.2.3
Date: Sat, 27 Apr 2024 17:14:39 +0000
Message-ID: <307250.c2081104056@nixpkgs.nixlore.dev>
In-Reply-To: <307250@nixpkgs.nixlore.dev>
References: <307250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307250#issuecomment-2081104056
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ocamlPackages.ocaml-freestanding

  36 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1_hardened.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxKernel.packages.linux_6_8.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_zen.virtualbox
- python312Packages.cot
- python312Packages.cot.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

  52 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python311Packages.cot)
- cot.dist (python311Packages.cot.dist)
- gnome.gnome-boxes
- guestfs-tools
- libguestfs
- libguestfs-with-appliance
- lima
- lima-bin
- lxd-lts
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.qemu
- python311Packages.qemu.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.qemu
- python312Packages.qemu.dist
- qemu
- qemu-python-utils
- qemu-python-utils.dist
- qemu-utils
- qemu-utils.debug
- qemu.debug
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.ga
- qtemu
- quickemu
- solo5
- solo5.debug
- vagrant
- zpool-auto-expand-partitions
