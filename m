From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libvirt: 10.5.0 -> 10.9.0
Date: Sun, 10 Nov 2024 01:57:32 +0000
Message-ID: <353684.c2466544864@nixpkgs.nixlore.dev>
In-Reply-To: <353684@nixpkgs.nixlore.dev>
References: <353684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353684#issuecomment-2466544864
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353684`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc

  :x: 7 packages failed to build:

- appvm
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- virt-manager
- virt-manager.dist
- virt-viewer

  :white_check_mark: 13 packages built:

- fdroidserver
- fdroidserver.dist
- libvirt
- mgmt
- ocamlPackages.ocaml_libvirt
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc

  :white_check_mark: 20 packages built:

- appvm
- fdroidserver
- fdroidserver.dist
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- ocamlPackages.ocaml_libvirt
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- virt-manager
- virt-manager.dist
- virt-viewer
```bash
 > FAILED: libvirt-gconfig/libvirt-gconfig-1.0.0.dylib.p/libvirt-gconfig-object.c.o
┃        > clang -Ilibvirt-gconfig/libvirt-gconfig-1.0.0.dylib.p -Ilibvirt-gconfig -I../libvirt-gconfig -I. -I.. -I/nix/store/apwza1bg5jyl8bks1nbkd3i08w9c7ms2-libvirt-10.9.0/include …
┃        > ../libvirt-gconfig/libvirt-gconfig-object.c:810:1: error: stack frame size (264) exceeds limit (256) in 'gvir_config_object_set_attribute_with_type' [-Werror,-Wframe-large…
┃        > gvir_config_object_set_attribute_with_type(GVirConfigObject *object, ...)
┃        > ^
┃        > 48/264 (18.18%) spills, 216/264 (81.82%) variables
┃        > 1 error generated.
┃        > [11/167] Linking target libvirt-glib/libvirt-glib-1.0.0.dylib
