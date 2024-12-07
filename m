From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_xen:_4.19.0-unstable-2024-11-12_=E2=86=92_4.19.?= =?utf-8?q?1?=
Date: Sat, 07 Dec 2024 16:01:46 +0000
Message-ID: <362847.c2525224677@nixpkgs.nixlore.dev>
In-Reply-To: <362847@nixpkgs.nixlore.dev>
References: <362847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362847#issuecomment-2525224677
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh no
```console
RPATH of binary /nix/store/dipycyfl8jp8vq8sz6n1adxmh6wajdbg-xen-4.19.1/lib/ocaml/5.2.1/site-lib/xeneventchn/dllxeneventchn_stubs.so contains a forbidden reference to /build/
```
```console
$ readelf -d /nix/store/dipycyfl8jp8vq8sz6n1adxmh6wajdbg-xen-4.19.1/lib/ocaml/5.2.1/site-lib/xeneventchn/dllxeneventchn_stubs.so
 Tag                Type                 Name/Value 
 0x000000000000001d (RUNPATH)            Library runpath: [/build/xen-ccf4008/tools/ocaml/libs/eventchn/../../../../tools/libs/evtchn:/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib]
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362847`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- qubes-core-vchan-xen

  :x: 65 packages failed to build:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- garble
- gnome-boxes
- guestfs-tools
- htcondor
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- librenms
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
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- prometheus-libvirt-exporter
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.xen
- python311Packages.xen.boot
- python311Packages.xen.dev
- python311Packages.xen.doc
- python311Packages.xen.man
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- xen (python312Packages.xen)
- xen.boot (python312Packages.xen.boot)
- xen.dev (python312Packages.xen.dev)
- xen.doc (python312Packages.xen.doc)
- xen.man (python312Packages.xen.man)
- qemu_xen
- qemu_xen.debug
- qemu_xen.ga
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- xen-guest-agent
