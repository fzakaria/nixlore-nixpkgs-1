From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.2 -> 0.16.0
Date: Sun, 13 Jul 2025 12:33:02 +0000
Message-ID: <408888.c3067021537@nixpkgs.nixlore.dev>
In-Reply-To: <408888@nixpkgs.nixlore.dev>
References: <408888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408888#issuecomment-3067021537
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408888`
Commit: `7966b5452bd2326c9cb1530f186d5ace6ced237a`

---
### `x86_64-linux`

  :white_check_mark: 50 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- goldboot
- kata-runtime
- libguestfs
- libguestfs.guestfsd
- lima
- lxd-lts
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- spice
- vagrant
- virt-v2v
- vmctl
- x11spice

---
### `aarch64-linux`

  :white_check_mark: 34 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- goldboot
- kata-runtime
- libguestfs
- libguestfs.guestfsd
- lima
- lxd-lts
- nemu
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qtemu
- quickemu
- rkboot
- spice
- vagrant
- vmctl
- x11spice

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- virt-manager

  :white_check_mark: 35 packages built:

- OVMFFull
- OVMFFull.fd
- appvm
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- darwin.linux-builder (darwin.linux-builder-x86_64)
- goldboot
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- mgmt
- out-of-tree
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- prometheus-libvirt-exporter
- python312Packages.cot
- python312Packages.cot.dist
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- quickemu
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- spice
- virt-viewer

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- OVMFFull
- OVMFFull.fd
- goldboot
- quickemu

  :x: 7 packages failed to build:

- fdroidserver
- fdroidserver.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- virt-manager

  :white_check_mark: 36 packages built:

- appvm
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- darwin.linux-builder
- darwin.linux-builder-x86_64
- diffoscope
- diffoscope.dist
- diffoscope.man
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- mgmt
- out-of-tree
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.cot
- python312Packages.cot.dist
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- spice
- virt-viewer

---

Error logs: `x86_64-darwin`

python312Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/8k6pmq8gq1zjw05jg2z706jfwj16fhp7-python3.12-libvirt-11.5.0/lib
checking for references to /private/tmp/nix-build-python3.12-libvirt-11.5.0.drv-0/ in /nix/store/g874qgqdgjyksf25h5w186bmafqm6l7v-python3.12-libvirt-11.5.0-dist...
patching script interpreter paths in /nix/store/g874qgqdgjyksf25h5w186bmafqm6l7v-python3.12-libvirt-11.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8626029056:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
8626029056:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8626029056:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

python313Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/99gvq821q71jpl0yfz8qlpas8f9nvs3b-python3.13-libvirt-11.5.0/lib
checking for references to /private/tmp/nix-build-python3.13-libvirt-11.5.0.drv-0/ in /nix/store/sfc0qahi6lhdqzw9jfcl21a0kcfj4nyw-python3.13-libvirt-11.5.0-dist...
patching script interpreter paths in /nix/store/sfc0qahi6lhdqzw9jfcl21a0kcfj4nyw-python3.13-libvirt-11.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8626565632:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
8626565632:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8626565632:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

---

Error logs: `aarch64-darwin`

python312Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/lbpzkbv7a5gjr6rhsfvzcygn2kjq4ixn-python3.12-libvirt-11.5.0/lib
checking for references to /private/tmp/nix-build-python3.12-libvirt-11.5.0.drv-0/ in /nix/store/q654l2b21ima3a8g0mjid3c3ds413r3v-python3.12-libvirt-11.5.0-dist...
patching script interpreter paths in /nix/store/q654l2b21ima3a8g0mjid3c3ds413r3v-python3.12-libvirt-11.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8685395712:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
8685395712:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8685395712:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>

python313Packages.libvirt
<pre>stripping (with command strip and flags -S) in  /nix/store/wxgwswvn1ckd2dwvk634vp2jcm6y6fn2-python3.13-libvirt-11.5.0/lib
checking for references to /private/tmp/nix-build-python3.13-libvirt-11.5.0.drv-0/ in /nix/store/6daahic71csngsrpyrh6b71ca8yx1lir-python3.13-libvirt-11.5.0-dist...
patching script interpreter paths in /nix/store/6daahic71csngsrpyrh6b71ca8yx1lir-python3.13-libvirt-11.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Auto configuration failed
8685395712:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
8685395712:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
8685395712:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/1c8f7852-1ca9-11f0-b28b-226177e5bb69/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:</pre>
