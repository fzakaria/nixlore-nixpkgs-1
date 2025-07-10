From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.7.4 -> 12.7.7
Date: Thu, 10 Jul 2025 10:52:30 +0000
Message-ID: <423176.c3056911680@nixpkgs.nixlore.dev>
In-Reply-To: <423176@nixpkgs.nixlore.dev>
References: <423176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423176#issuecomment-3056911680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423176`
Commit: `b5e05fdd98f982d5d2044eec66477fc2a01528fc`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- linuxPackages_latest-libre.zfs_2_2 (linuxKernel.packages.linux_latest_libre.zfs_2_2)
- linuxPackages_latest-libre.zfs_2_3 (linuxKernel.packages.linux_latest_libre.zfs_2_3, linuxPackages_latest-libre.zfs_unstable)
- linuxPackages-libre.zfs_2_2 (linuxKernel.packages.linux_libre.zfs_2_2)
- linuxPackages-libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_2_3, linuxPackages-libre.zfs_unstable)

  :white_check_mark: 118 packages built:

- appvm
- booster
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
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
- hw-probe
- i3blocks-gaps
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libsForQt5.partitionmanager (plasma5Packages.partitionmanager)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linuxKernel.packages.linux_5_10.zfs_2_2
- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxPackages_5_10_hardened.zfs_2_2 (linuxKernel.packages.linux_5_10_hardened.zfs_2_2)
- linuxPackages_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_2_3, linuxPackages_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_2
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxPackages_5_15_hardened.zfs_2_2 (linuxKernel.packages.linux_5_15_hardened.zfs_2_2)
- linuxPackages_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_2_3, linuxPackages_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_2_2
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_2
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxPackages.zfs_2_2 (linuxKernel.packages.linux_6_12.zfs_2_2)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_2_3, linuxPackages.zfs_unstable)
- linuxPackages_hardened.zfs_2_2 (linuxPackages_6_12_hardened.zfs_2_2)
- linuxPackages_hardened.zfs_2_3 (linuxPackages_6_12_hardened.zfs_2_3, linuxPackages_hardened.zfs_unstable)
- linuxPackages_latest.zfs_2_2 (linuxKernel.packages.linux_6_15.zfs_2_2)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_6_15.zfs_2_3, linuxPackages_latest.zfs_unstable)
- linuxPackages_6_1_hardened.zfs_2_2 (linuxKernel.packages.linux_6_1_hardened.zfs_2_2)
- linuxPackages_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_2_3, linuxPackages_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_2
- linuxKernel.packages.linux_6_6.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_6_6_hardened.zfs_2_2 (linuxKernel.packages.linux_6_6_hardened.zfs_2_2)
- linuxPackages_6_6_hardened.zfs_2_3 (linuxKernel.packages.linux_6_6_hardened.zfs_2_3, linuxPackages_6_6_hardened.zfs_unstable)
- linuxPackages_lqx.zfs_2_2 (linuxKernel.packages.linux_lqx.zfs_2_2)
- linuxPackages_lqx.zfs_2_3 (linuxKernel.packages.linux_lqx.zfs_2_3, linuxPackages_lqx.zfs_unstable)
- linuxPackages_xanmod.zfs_2_2 (linuxKernel.packages.linux_xanmod.zfs_2_2)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_2_2 (linuxKernel.packages.linux_xanmod_latest.zfs_2_2, linuxPackages_xanmod_stable.zfs_2_2)
- linuxPackages_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_2_3, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_2_2 (linuxKernel.packages.linux_zen.zfs_2_2)
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3, linuxPackages_zen.zfs_unstable)
- mgmt
- minikube
- multipass
- nagiosPlugins.check_zfs
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sanoid
- sysstat
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_2_3, zfs_unstable)
- zfs.dev (zfs_2_3.dev, zfs_unstable.dev)
- zfs_2_2
- zfs_2_2.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- docker-machine-kvm2
- linuxKernel.packages.linux_5_4.zfs_2_2
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxPackages_latest-libre.zfs_2_2 (linuxKernel.packages.linux_latest_libre.zfs_2_2)
- linuxPackages_latest-libre.zfs_2_3 (linuxKernel.packages.linux_latest_libre.zfs_2_3, linuxPackages_latest-libre.zfs_unstable)
- linuxPackages-libre.zfs_2_2 (linuxKernel.packages.linux_libre.zfs_2_2)
- linuxPackages-libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_2_3, linuxPackages-libre.zfs_unstable)

  :white_check_mark: 95 packages built:

- appvm
- booster
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- collectd
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- hw-probe
- i3blocks-gaps
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libsForQt5.partitionmanager (plasma5Packages.partitionmanager)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_5_10.zfs_2_2
- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxPackages_5_10_hardened.zfs_2_2 (linuxKernel.packages.linux_5_10_hardened.zfs_2_2)
- linuxPackages_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_2_3, linuxPackages_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_2
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxPackages_5_15_hardened.zfs_2_2 (linuxKernel.packages.linux_5_15_hardened.zfs_2_2)
- linuxPackages_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_2_3, linuxPackages_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_2
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxPackages.zfs_2_2 (linuxKernel.packages.linux_6_12.zfs_2_2)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_2_3, linuxPackages.zfs_unstable)
- linuxPackages_hardened.zfs_2_2 (linuxPackages_6_12_hardened.zfs_2_2)
- linuxPackages_hardened.zfs_2_3 (linuxPackages_6_12_hardened.zfs_2_3, linuxPackages_hardened.zfs_unstable)
- linuxPackages_latest.zfs_2_2 (linuxKernel.packages.linux_6_15.zfs_2_2)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_6_15.zfs_2_3, linuxPackages_latest.zfs_unstable)
- linuxPackages_6_1_hardened.zfs_2_2 (linuxKernel.packages.linux_6_1_hardened.zfs_2_2)
- linuxPackages_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_2_3, linuxPackages_6_1_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_2
- linuxKernel.packages.linux_6_6.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_6_6_hardened.zfs_2_2 (linuxKernel.packages.linux_6_6_hardened.zfs_2_2)
- linuxPackages_6_6_hardened.zfs_2_3 (linuxKernel.packages.linux_6_6_hardened.zfs_2_3, linuxPackages_6_6_hardened.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu_full
- qemu_full.doc
- qemu_full.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sanoid
- sysstat
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_2_3, zfs_unstable)
- zfs.dev (zfs_2_3.dev, zfs_unstable.dev)
- zfs_2_2
- zfs_2_2.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `aarch64-linux`

docker-machine-kvm2
<pre>https://cache.nixos.org/nar/1lmyaaa51pfza4px7l9f30icm36v9n3677nmyaz8mqhwm692nf39.nar.xz
https://cache.nixos.org/dishsph00gnbfzg2v810q75wfc6xrn1j.narinfo
https://nix-community.cachix.org/dishsph00gnbfzg2v810q75wfc6xrn1j.narinfo
https://temp-cache.nix-community.org/dishsph00gnbfzg2v810q75wfc6xrn1j.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/k13mx5vvhqcpgxwzrvy11slsx86p23d5-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
skipping kvm2-arm64 till https://github.com/kubernetes/minikube/issues/19959 is fixed
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
install: cannot stat 'out/docker-machine-driver-kvm2': No such file or directory</pre>
