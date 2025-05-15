From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch with XSA-469
Date: Thu, 15 May 2025 09:51:16 +0000
Message-ID: <406506.r2843038834@nixpkgs.nixlore.dev>
In-Reply-To: <406506@nixpkgs.nixlore.dev>
References: <406506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406506#pullrequestreview-2843038834
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes look good, an approval from a nixpkgs Xen team member and nixpkgs-review shows no unexpected issue, let's merge.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406506`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- htcondor
- python313Packages.guestfs
- python313Packages.guestfs.dist
- qubes-core-vchan-xen

  :x: 4 packages failed to build:

- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga

  :white_check_mark: 57 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- libguestfs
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
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
