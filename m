From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Wed, 20 Dec 2023 18:51:39 +0000
Message-ID: <267666.r1791484601@nixpkgs.nixlore.dev>
In-Reply-To: <267666@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#pullrequestreview-1791484601
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 267666` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- qemu_xen
- qemu_xen-light
- qemu_xen-light.debug
- qemu_xen-light.ga
- qemu_xen.debug
- qemu_xen.ga
- qemu_xen_4_15
- qemu_xen_4_15-light
- qemu_xen_4_15-light.debug
- qemu_xen_4_15-light.ga
- qemu_xen_4_15.debug
- qemu_xen_4_15.ga

  1 package failed to build:

- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)

  82 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python311Packages.cot)
- cot.dist (python311Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- gnome.gnome-boxes
- guestfs-tools
- incus
- libguestfs
- lima
- lima-bin
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_1.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_6_1_hardened.virtualbox)
- linuxKernel.packages.linux_6_5.virtualbox
- linuxPackages_6_5_hardened.virtualbox (linuxKernel.packages.linux_6_5_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_6.virtualbox)
- linuxPackages_6_6_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- lxd
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- multipass
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python310Packages.cot
- python310Packages.cot.dist
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- qemu
- qemu-utils
- qemu-utils.debug
- qemu.debug
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.ga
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
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vagrant
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
- zpool-auto-expand-partitions

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
