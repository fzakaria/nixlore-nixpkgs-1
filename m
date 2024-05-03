From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4; python3Packages.py-libzfs: 22.12.4.2 -> 24.04.0
Date: Fri, 03 May 2024 02:14:10 +0000
Message-ID: <308642.c2092025795@nixpkgs.nixlore.dev>
In-Reply-To: <308642@nixpkgs.nixlore.dev>
References: <308642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308642#issuecomment-2092025795
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- htcondor
- nixops_unstablePlugins.nixops-libvirtd
- nixops_unstablePlugins.nixops-libvirtd.dist
- nixops_unstable_full
- nixops_unstable_full.dist
- python311Packages.py-libzfs
- python311Packages.py-libzfs.dist
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist

  89 packages built:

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
- docker-machine-kvm2
- easysnap
- facter
- gnome.gnome-boxes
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
- librenms
- libsForQt5.partitionmanager
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfs_unstable)
- linuxKernel.packages.linux_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_1_hardened.zfs (linuxKernel.packages.linux_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_hardened.zfs (linuxKernel.packages.linux_6_6_hardened.zfs ,linuxKernel.packages.linux_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_8.zfs (linuxKernel.packages.linux_6_8.zfs_unstable)
- linuxKernel.packages.linux_latest_libre.zfs (linuxKernel.packages.linux_latest_libre.zfs_unstable)
- linuxKernel.packages.linux_libre.zfs (linuxKernel.packages.linux_libre.zfs_unstable)
- linuxKernel.packages.linux_lqx.zfs (linuxKernel.packages.linux_lqx.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxKernel.packages.linux_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfs_unstable ,linuxKernel.packages.linux_xanmod_stable.zfs ,linuxKernel.packages.linux_xanmod_stable.zfs_unstable)
- linuxKernel.packages.linux_zen.zfs (linuxKernel.packages.linux_zen.zfs_unstable)
- mgmt
- minikube
- multipass
- ocamlPackages.ocaml_libvirt
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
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
- zfs (zfs_unstable)
- zfs.dev (zfs_unstable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer

The py-libzfs failure seems legitimate and due to an API change—will see if I can make a patch. Haven’t looked at the others yet.
