From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Wed, 22 Nov 2023 07:08:26 +0000
Message-ID: <269097.c1822221740@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#issuecomment-1822221740
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Result of `nixpkgs-review pr 269097` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libvmi
- rubyPackages_2_7.ruby-libvirt

  91 packages built:

- appvm
- booster
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- check_zfs
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome.gnome-boxes
- guestfs-tools
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- libguestfs
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsStable)
- linuxPackages_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfs ,linuxPackages_4_19_hardened.zfsStable)
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfsStable)
- linuxPackages_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs ,linuxPackages_5_10_hardened.zfsStable)
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfsStable)
- linuxPackages_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs ,linuxPackages_5_15_hardened.zfsStable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsStable)
- linuxPackages_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfs ,linuxPackages_5_4_hardened.zfsStable)
- linuxPackages.zfs (linuxKernel.packages.linux_6_1.zfs ,linuxPackages.zfsStable)
- linuxPackages_hardened.zfs (linuxPackages_6_1_hardened.zfs ,linuxPackages_hardened.zfsStable)
- linuxKernel.packages.linux_6_5.zfs (linuxKernel.packages.linux_6_5.zfsStable)
- linuxPackages_6_5_hardened.zfs (linuxKernel.packages.linux_6_5_hardened.zfs ,linuxPackages_6_5_hardened.zfsStable)
- linuxPackages_latest.zfs (linuxKernel.packages.linux_6_6.zfs ,linuxPackages_latest.zfsStable)
- linuxPackages_latest-libre.zfs (linuxKernel.packages.linux_latest_libre.zfs ,linuxPackages_latest-libre.zfsStable)
- linuxPackages-libre.zfs (linuxKernel.packages.linux_libre.zfs ,linuxPackages-libre.zfsStable)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfsStable)
- linuxPackages_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfs ,linuxPackages_testing_bcachefs.zfsStable)
- linuxPackages_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfs ,linuxPackages_xanmod_latest.zfsStable ,linuxPackages_xanmod_stable.zfs ,linuxPackages_xanmod_stable.zfsStable)
- linuxPackages_zen.zfs (linuxKernel.packages.linux_zen.zfs ,linuxPackages_zen.zfsStable)
- mgmt
- minikube
- minishift
- multipass
- nixops_unstable
- nixops_unstable.dist
- partition-manager
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python310Packages.libvirt
- python310Packages.libvirt.dist
- python310Packages.py-libzfs
- python310Packages.py-libzfs.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-libzfs
- python311Packages.py-libzfs.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sanoid
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- zfs (zfsStable)
- zfs.dev (zfsStable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer
