From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: update drivedb rev 5388 -> 5661
Date: Thu, 13 Feb 2025 06:41:44 +0000
Message-ID: <381215.c2655670838@nixpkgs.nixlore.dev>
In-Reply-To: <381215@nixpkgs.nixlore.dev>
References: <381215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381215#issuecomment-2655670838
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381215`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.zfs_2_2
- linuxKernel.packages.linux_5_4_hardened.zfs_2_3
- linuxKernel.packages.linux_5_4_hardened.zfs_unstable
- linuxKernel.packages.linux_6_13.zfs_2_2
- linuxKernel.packages.linux_6_13.zfs_2_3
- linuxKernel.packages.linux_6_13.zfs_unstable
- linuxKernel.packages.linux_latest_libre.zfs_2_2
- linuxKernel.packages.linux_latest_libre.zfs_2_3
- linuxKernel.packages.linux_latest_libre.zfs_unstable
- linuxKernel.packages.linux_zen.zfs_2_2
- linuxKernel.packages.linux_zen.zfs_2_3
- linuxKernel.packages.linux_zen.zfs_unstable

  :x: 5 packages failed to build:

- htcondor
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 139 packages built:

- appvm
- booster
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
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
- garble
- gnome-boxes
- gnomeExtensions.freon
- gsmartcontrol
- guestfs-tools
- hddfancontrol
- hddfancontrol.dist
- hw-probe
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- kdePackages.plasma-disks
- kdePackages.plasma-disks.debug
- kdePackages.plasma-disks.dev
- kdePackages.plasma-disks.devtools
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- librenms
- libsForQt5.kinfocenter
- libsForQt5.partitionmanager
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linuxKernel.packages.linux_5_10.zfs_2_2
- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_10_hardened.zfs_2_2
- linuxKernel.packages.linux_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_2
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_5_15_hardened.zfs_2_2
- linuxKernel.packages.linux_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_2_2
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_2
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_11.zfs_2_2
- linuxKernel.packages.linux_6_11.zfs_2_3 (linuxKernel.packages.linux_6_11.zfs_unstable)
- linuxKernel.packages.linux_6_11_hardened.zfs_2_2
- linuxKernel.packages.linux_6_11_hardened.zfs_2_3 (linuxKernel.packages.linux_6_11_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_2
- linuxKernel.packages.linux_6_12.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxKernel.packages.linux_hardened.zfs_2_2 (linuxKernel.packages.linux_6_12_hardened.zfs_2_2)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3 ,linuxKernel.packages.linux_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1_hardened.zfs_2_2
- linuxKernel.packages.linux_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_2
- linuxKernel.packages.linux_6_6.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_6_6_hardened.zfs_2_2
- linuxKernel.packages.linux_6_6_hardened.zfs_2_3 (linuxKernel.packages.linux_6_6_hardened.zfs_unstable)
- linuxKernel.packages.linux_libre.zfs_2_2
- linuxKernel.packages.linux_libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_unstable)
- linuxKernel.packages.linux_lqx.zfs_2_2
- linuxKernel.packages.linux_lqx.zfs_2_3 (linuxKernel.packages.linux_lqx.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs_2_2 (linuxKernel.packages.linux_xanmod_latest.zfs_2_2 ,linuxKernel.packages.linux_xanmod_stable.zfs_2_2)
- linuxKernel.packages.linux_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_unstable ,linuxKernel.packages.linux_xanmod_latest.zfs_2_3 ,linuxKernel.packages.linux_xanmod_latest.zfs_unstable ,linuxKernel.packages.linux_xanmod_stable.zfs_2_3 ,linuxKernel.packages.linux_xanmod_stable.zfs_unstable)
- mgmt
- minikube
- multipass
- nagiosPlugins.check_smartmon
- nagiosPlugins.check_zfs
- nwipe
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- prometheus-libvirt-exporter
- prometheus-smartctl-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.pysmart
- python312Packages.pysmart.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.pysmart
- python313Packages.pysmart.dist
- qdiskinfo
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
- scrutiny-collector
- smartmontools
- snapraid
- tlp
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
- zfs_2_2
- zfs_2_2.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer
