From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-utils,rpcbind: enable PIE hardening
Date: Fri, 30 May 2025 22:27:43 +0000
Message-ID: <411916.c2923651359@nixpkgs.nixlore.dev>
In-Reply-To: <411916@nixpkgs.nixlore.dev>
References: <411916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411916#issuecomment-2923651359
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now no more "failed to build"s with https://github.com/NixOS/nixpkgs/pull/412079 merged.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411916`
Commit: `a2ae710f93d4afe417b2ad12ca105cfdbeb5dc5b`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- htcondor

  :white_check_mark: 99 packages built:

- appvm
- autofs5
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
- freeipa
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
- mgmt
- minikube
- multipass
- nagiosPlugins.check_zfs
- nfs-ganesha
- nfs-ganesha.man
- nfs-ganesha.tools
- nfs-utils
- nfs-utils.dev
- nfs-utils.lib
- nfs-utils.man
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
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rpcbind
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- samba4Full
- samba4Full.dev
- samba4Full.man
- sanoid
- sssd
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- ypbind-mt
- zfs (zfs_unstable)
- zfs.dev (zfs_unstable.dev)
- zfs_2_2
- zfs_2_2.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer
