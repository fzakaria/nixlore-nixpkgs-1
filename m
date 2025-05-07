From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp, darwin.linux-builder: fix DNS resolution using libslirp on MacOS
Date: Wed, 07 May 2025 03:33:22 +0000
Message-ID: <398952.c2856918994@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952#issuecomment-2856918994
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398952`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- tests.devShellTools.nixos

  :white_check_mark: 88 packages built:

- OVMFFull
- OVMFFull.fd
- _86Box
- _86Box-with-roms
- airlift
- airlift.dist
- buildah
- buildah.man
- charliecloud
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- debos
- devcontainer
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker (docker_27)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_26
- docker_28
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- fn-cli
- goldboot
- kata-runtime
- krunvm
- libguestfs
- libguestfs.guestfsd
- libslirp
- libslirp.debug
- lima
- lima-bin
- lxd-lts
- melonDS
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- pipework
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.cot
- python313Packages.cot.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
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
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- slirp4netns
- solo5
- solo5.debug
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vagrant
- virt-v2v
- vmctl
- wrkflw
- xemu
- xemu.debug

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- _86Box-with-roms

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist
- tests.devShellTools.nixos

  :white_check_mark: 72 packages built:

- OVMFFull
- OVMFFull.fd
- _86Box
- airlift
- airlift.dist
- buildah
- buildah.man
- charliecloud
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- debos
- devcontainer
- docker (docker_27)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_26
- docker_28
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- fn-cli
- goldboot
- kata-runtime
- krunvm
- libguestfs
- libguestfs.guestfsd
- libslirp
- libslirp.debug
- lima
- lima-bin
- lxd-lts
- melonDS
- nemu
- out-of-tree
- pipework
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.cot
- python313Packages.cot.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- qemu
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.doc
- qemu_test.ga
- qtemu
- quickemu
- rkboot
- slirp4netns
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vagrant
- vmctl
- wrkflw
- xemu
- xemu.debug

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc

  :x: 12 packages failed to build:

- colima
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- lima-bin
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- virt-manager

  :white_check_mark: 38 packages built:

- OVMFFull
- OVMFFull.fd
- _86Box
- _86Box-with-roms
- appvm
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- darwin.linux-builder (darwin.linux-builder-x86_64)
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- goldboot
- libslirp
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- melonDS
- mgmt
- out-of-tree
- prometheus-libvirt-exporter
- python313Packages.cot
- python313Packages.cot.dist
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- quickemu
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- virt-viewer

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- OVMFFull
- OVMFFull.fd
- goldboot
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- quickemu

  :x: 7 packages failed to build:

- fdroidserver
- fdroidserver.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- virt-manager

  :white_check_mark: 41 packages built:

- _86Box
- _86Box-with-roms
- appvm
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- darwin.linux-builder
- darwin.linux-builder-x86_64
- diffoscope
- diffoscope.dist
- diffoscope.man
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- libslirp
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- lima-bin
- melonDS
- mgmt
- out-of-tree
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.cot
- python313Packages.cot.dist
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- virt-viewer
