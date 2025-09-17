From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: include UninstallMemAttrProtocol patch
Date: Wed, 17 Sep 2025 22:11:51 +0000
Message-ID: <420069.c3304709217@nixpkgs.nixlore.dev>
In-Reply-To: <420069@nixpkgs.nixlore.dev>
References: <420069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420069#issuecomment-3304709217
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420069 --additional-package nixosTests.incus-lts.virtual-machine`
Commit: `11b932cb61c11ebae3d9eaed966f76e063ba42df`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lxd-lts
- virt-manager-qt

  :x: 3 packages failed to build:

- librenms
- mgmt
- multipass

  :white_check_mark: 1 test built:

- nixosTests.incus-lts.virtual-machine

  :white_check_mark: 68 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- goldboot
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- minikube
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
- python312Packages.xen
- python312Packages.xen.boot
- python312Packages.xen.dev
- python312Packages.xen.doc
- python312Packages.xen.man
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- lxd-lts

  :white_check_mark: 1 test built:

- nixosTests.incus-lts.virtual-machine

  :white_check_mark: 6 packages built:

- OVMF
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- goldboot
- quickemu

---

Error logs: `x86_64-linux`

mgmt
<pre>substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn&#x27;t match anything in file &#x27;./vendor/go.etcd.io/bbolt/Makefile&#x27;
substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn&#x27;t match anything in file &#x27;./vendor/go.opentelemetry.io/otel/Makefile&#x27;
substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn&#x27;t match anything in file &#x27;./docs/Makefile&#x27;
patching script interpreter paths in misc/header.sh
misc/header.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash&quot;
bash: line 1: git: command not found
bash: line 1: git: command not found
Generating: lexer...
Generating: parser...
Generating: interpolation...
Generating: type kind strings...
Generating: funcs...
Building subPackage ./.
# github.com/purpleidea/mgmt/lang/funcs/core
lang/funcs/core/generated_funcs.go:2060:20: undefined: runtime.Bool
lang/funcs/core/generated_funcs.go:2075:20: undefined: runtime.Bytes
lang/funcs/core/generated_funcs.go:2089:20: undefined: runtime.Float64
lang/funcs/core/generated_funcs.go:2102:20: undefined: runtime.Int64
lang/funcs/core/generated_funcs.go:2116:20: undefined: runtime.String
lang/funcs/core/generated_funcs.go:2353:14: undefined: strings.HasPrefixFold</pre>
