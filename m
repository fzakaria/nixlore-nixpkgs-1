From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] smartmontools: update drivedb rev 5388 -> 5661
Date: Thu, 13 Feb 2025 21:07:29 +0000
Message-ID: <381658.c2657712645@nixpkgs.nixlore.dev>
In-Reply-To: <381658@nixpkgs.nixlore.dev>
References: <381658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381658#issuecomment-2657712645
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381658`

---
### `x86_64-linux`

  :fast_forward: 20 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.zfs
- linuxKernel.packages.linux_5_4_hardened.zfs_2_1
- linuxKernel.packages.linux_5_4_hardened.zfs_2_3
- linuxKernel.packages.linux_5_4_hardened.zfs_unstable
- linuxKernel.packages.linux_6_11.zfs_2_1
- linuxKernel.packages.linux_6_11_hardened.zfs_2_1
- linuxKernel.packages.linux_6_12.zfs_2_1
- linuxKernel.packages.linux_6_12_hardened.zfs_2_1
- linuxKernel.packages.linux_6_13.zfs
- linuxKernel.packages.linux_6_13.zfs_2_1
- linuxKernel.packages.linux_6_13.zfs_2_3
- linuxKernel.packages.linux_6_13.zfs_unstable
- linuxKernel.packages.linux_latest_libre.zfs
- linuxKernel.packages.linux_latest_libre.zfs_2_1
- linuxKernel.packages.linux_latest_libre.zfs_2_3
- linuxKernel.packages.linux_latest_libre.zfs_unstable
- linuxKernel.packages.linux_lqx.zfs_2_1
- linuxKernel.packages.linux_xanmod_latest.zfs_2_1
- linuxKernel.packages.linux_xanmod_stable.zfs_2_1
- linuxKernel.packages.linux_zen.zfs_2_1

  :white_check_mark: 163 packages built:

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
- htcondor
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
- linuxKernel.packages.linux_5_10.zfs
- linuxKernel.packages.linux_5_10.zfs_2_1
- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_10_hardened.zfs
- linuxKernel.packages.linux_5_10_hardened.zfs_2_1
- linuxKernel.packages.linux_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs
- linuxKernel.packages.linux_5_15.zfs_2_1
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_5_15_hardened.zfs
- linuxKernel.packages.linux_5_15_hardened.zfs_2_1
- linuxKernel.packages.linux_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs
- linuxKernel.packages.linux_5_4.zfs_2_1
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs
- linuxKernel.packages.linux_6_1.zfs_2_1
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_11.zfs
- linuxKernel.packages.linux_6_11.zfs_2_3 (linuxKernel.packages.linux_6_11.zfs_unstable)
- linuxKernel.packages.linux_6_11_hardened.zfs
- linuxKernel.packages.linux_6_11_hardened.zfs_2_3 (linuxKernel.packages.linux_6_11_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs
- linuxKernel.packages.linux_6_12.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxKernel.packages.linux_6_12_hardened.zfs
- linuxKernel.packages.linux_6_12_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1_hardened.zfs
- linuxKernel.packages.linux_6_1_hardened.zfs_2_1
- linuxKernel.packages.linux_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs
- linuxKernel.packages.linux_6_6.zfs_2_1
- linuxKernel.packages.linux_6_6.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_hardened.zfs (linuxKernel.packages.linux_6_6_hardened.zfs)
- linuxKernel.packages.linux_hardened.zfs_2_1 (linuxKernel.packages.linux_6_6_hardened.zfs_2_1)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_6_hardened.zfs_2_3 ,linuxKernel.packages.linux_hardened.zfs_unstable)
- linuxKernel.packages.linux_libre.zfs
- linuxKernel.packages.linux_libre.zfs_2_1
- linuxKernel.packages.linux_libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_unstable)
- linuxKernel.packages.linux_lqx.zfs
- linuxKernel.packages.linux_lqx.zfs_2_3 (linuxKernel.packages.linux_lqx.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs
- linuxKernel.packages.linux_xanmod.zfs_2_1
- linuxKernel.packages.linux_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxKernel.packages.linux_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_stable.zfs)
- linuxKernel.packages.linux_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_unstable ,linuxKernel.packages.linux_xanmod_stable.zfs_2_3 ,linuxKernel.packages.linux_xanmod_stable.zfs_unstable)
- linuxKernel.packages.linux_zen.zfs
- linuxKernel.packages.linux_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_unstable)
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
- prometheus-smartctl-exporter
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-libzfs
- python311Packages.py-libzfs.dist
- python311Packages.pysmart
- python311Packages.pysmart.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python312Packages.pysmart
- python312Packages.pysmart.dist
- qdiskinfo
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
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
- zfs
- zfs.dev
- zfs_2_1
- zfs_2_1.dev
- zfs_2_3 (zfs_unstable)
- zfs_2_3.dev (zfs_unstable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer
