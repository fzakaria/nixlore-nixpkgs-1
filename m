From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.1 -> 2.2.2, zfs_2_1: 2.1.13 -> 2.1.14
Date: Fri, 01 Dec 2023 04:32:51 +0000
Message-ID: <271328.r1758985327@nixpkgs.nixlore.dev>
In-Reply-To: <271328@nixpkgs.nixlore.dev>
References: <271328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271328#pullrequestreview-1758985327
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good. Successfully ran `nix-build -A zfsStable.passthru.tests -A zfsUnstable.passthru.tests -A zfs_2_1.passthru.tests`

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_6.zfs_2_1
- linuxKernel.packages.linux_latest_libre.zfs_2_1
- linuxKernel.packages.linux_lqx.zfs_2_1
- linuxKernel.packages.linux_zen.zfs_2_1

  2 packages failed to build:

- linuxKernel.packages.linux_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfsUnstable)
- linuxKernel.packages.linux_testing_bcachefs.zfs_2_1

  107 packages built:

- appvm
- booster
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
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
- libguestfs
- libguestfs-with-appliance
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsUnstable)
- linuxKernel.packages.linux_4_19.zfs_2_1
- linuxKernel.packages.linux_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_19_hardened.zfs_2_1
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfsUnstable)
- linuxKernel.packages.linux_5_10.zfs_2_1
- linuxKernel.packages.linux_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_10_hardened.zfs_2_1
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfsUnstable)
- linuxKernel.packages.linux_5_15.zfs_2_1
- linuxKernel.packages.linux_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_15_hardened.zfs_2_1
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsUnstable)
- linuxKernel.packages.linux_5_4.zfs_2_1
- linuxKernel.packages.linux_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_4_hardened.zfs_2_1
- linuxKernel.packages.linux_6_1.zfs (linuxKernel.packages.linux_6_1.zfsUnstable)
- linuxKernel.packages.linux_6_1.zfs_2_1
- linuxKernel.packages.linux_hardened.zfs (linuxKernel.packages.linux_6_1_hardened.zfs ,linuxKernel.packages.linux_hardened.zfsUnstable)
- linuxKernel.packages.linux_hardened.zfs_2_1 (linuxKernel.packages.linux_6_1_hardened.zfs_2_1)
- linuxKernel.packages.linux_6_5.zfs (linuxKernel.packages.linux_6_5.zfsUnstable)
- linuxKernel.packages.linux_6_5.zfs_2_1
- linuxKernel.packages.linux_6_5_hardened.zfs (linuxKernel.packages.linux_6_5_hardened.zfsUnstable)
- linuxKernel.packages.linux_6_5_hardened.zfs_2_1
- linuxKernel.packages.linux_6_6.zfs (linuxKernel.packages.linux_6_6.zfsUnstable)
- linuxKernel.packages.linux_latest_libre.zfs (linuxKernel.packages.linux_latest_libre.zfsUnstable)
- linuxKernel.packages.linux_libre.zfs (linuxKernel.packages.linux_libre.zfsUnstable)
- linuxKernel.packages.linux_libre.zfs_2_1
- linuxKernel.packages.linux_lqx.zfs (linuxKernel.packages.linux_lqx.zfsUnstable)
- linuxKernel.packages.linux_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfsUnstable)
- linuxKernel.packages.linux_xanmod.zfs_2_1
- linuxKernel.packages.linux_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfsUnstable ,linuxKernel.packages.linux_xanmod_stable.zfs ,linuxKernel.packages.linux_xanmod_stable.zfsUnstable)
- linuxKernel.packages.linux_xanmod_latest.zfs_2_1 (linuxKernel.packages.linux_xanmod_stable.zfs_2_1)
- linuxKernel.packages.linux_zen.zfs (linuxKernel.packages.linux_zen.zfsUnstable)
- mgmt
- minikube
- minishift
- multipass
- nixops_unstable
- nixops_unstable.dist
- ocamlPackages.ocaml_libvirt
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
- rubyPackages.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- samba4Full
- samba4Full.dev
- samba4Full.man
- sanoid
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- zfs (zfsUnstable)
- zfs.dev (zfsUnstable.dev)
- zfs_2_1
- zfs_2_1.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
