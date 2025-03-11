From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_{2_3,unstable}: 2.3.0 -> 2.3.1
Date: Tue, 11 Mar 2025 13:04:34 +0000
Message-ID: <388821.c2714154541@nixpkgs.nixlore.dev>
In-Reply-To: <388821@nixpkgs.nixlore.dev>
References: <388821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388821#issuecomment-2714154541
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(failed packages are already broken)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.zfs_2_3
- linuxKernel.packages.linux_5_4_hardened.zfs_unstable

  :x: 5 packages failed to build:

- htcondor
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 104 packages built:

- appvm
- booster
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- guestfs-tools
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- librenms
- libsForQt5.partitionmanager
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_11.zfs_2_3 (linuxKernel.packages.linux_6_11.zfs_unstable)
- linuxKernel.packages.linux_6_11_hardened.zfs_2_3 (linuxKernel.packages.linux_6_11_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3, linuxKernel.packages.linux_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_13.zfs_2_3 (linuxKernel.packages.linux_6_13.zfs_unstable)
- linuxKernel.packages.linux_6_13_hardened.zfs_2_3 (linuxKernel.packages.linux_6_13_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_6_6_hardened.zfs_2_3 (linuxKernel.packages.linux_6_6_hardened.zfs_unstable)
- linuxKernel.packages.linux_latest_libre.zfs_2_3 (linuxKernel.packages.linux_latest_libre.zfs_unstable)
- linuxKernel.packages.linux_libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_unstable)
- linuxKernel.packages.linux_lqx.zfs_2_3 (linuxKernel.packages.linux_lqx.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxKernel.packages.linux_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_unstable, linuxKernel.packages.linux_xanmod_stable.zfs_2_3, linuxKernel.packages.linux_xanmod_stable.zfs_unstable)
- linuxKernel.packages.linux_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_unstable)
- mgmt
- minikube
- multipass
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- samba4Full
- samba4Full.dev
- samba4Full.man
- sanoid
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_unstable)
- zfs.dev (zfs_unstable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer
