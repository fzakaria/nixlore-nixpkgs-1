From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiscsi: 1.20.0 -> 1.20.3
Date: Mon, 23 Mar 2026 18:26:12 +0000
Message-ID: <405555.c4112799235@nixpkgs.nixlore.dev>
In-Reply-To: <405555@nixpkgs.nixlore.dev>
References: <405555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405555#issuecomment-4112799235
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405555`
Commit: `6ffb2e7e2015d681d4457cda0a267121ab5ce2b9`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- diffoscope
- diffoscope.dist
- diffoscope.man
- mgmt
- qemu_full
- qemu_full.doc

  :white_check_mark: 36 packages built:

- appvm
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- fdroidserver
- fdroidserver.dist
- libiscsi
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- lima-full
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- out-of-tree
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.cot
- python314Packages.cot.dist
- python314Packages.libvirt
- python314Packages.libvirt.dist
- qemu
- qemu.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- virt-manager
- virt-viewer

---

Error logs: `aarch64-darwin`

mgmt
<pre>Generating: parser...
Generating: interpolation...
Generating: wasm...
Generating: funcs...
Building subPackage ./.
# github.com/google/nftables/xt
vendor/github.com/google/nftables/xt/info.go:51:18: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:56:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:62:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/info.go:72:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:77:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:83:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:36:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:38:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:52:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:54:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:54:12: too many errors
# github.com/purpleidea/mgmt/util/password
util/password/password.go:58:27: undefined: unix.TCGETS
util/password/password.go:59:27: undefined: unix.TCSETS</pre>
