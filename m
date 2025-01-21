From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.46 -> 4.0.47
Date: Tue, 21 Jan 2025 08:36:13 +0000
Message-ID: <375436.c2603974169@nixpkgs.nixlore.dev>
In-Reply-To: <375436@nixpkgs.nixlore.dev>
References: <375436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375436#issuecomment-2603974169
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375436`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- ocamlPackages.ocaml-freestanding
- qubes-core-vchan-xen

  :x: 3 packages failed to build:

- htcondor
- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 85 packages built:

- OVMFFull
- OVMFFull.fd
- appvm
- bootiso
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- distrobuilder
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- fwanalyzer
- fwup
- garble
- gnome-boxes
- gparted
- guestfs-tools
- ipxe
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
- memtest86-efi
- mgmt
- minikube
- mtools
- multipass
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- xen (python312Packages.xen)
- xen.boot (python312Packages.xen.boot)
- xen.dev (python312Packages.xen.dev)
- xen.doc (python312Packages.xen.doc)
- xen.man (python312Packages.xen.man)
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.xen
- python313Packages.xen.boot
- python313Packages.xen.dev
- python313Packages.xen.doc
- python313Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- solo5
- solo5.debug
- syslinux
- unetbootin
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- wimlib
- woeusb
- xen-guest-agent
