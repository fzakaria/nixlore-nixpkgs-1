From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp, darwin.linux-builder: fix DNS resolution using libslirp on MacOS
Date: Wed, 30 Apr 2025 21:46:20 +0000
Message-ID: <398952.c2843361107@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952#issuecomment-2843361107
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

  :x: 6 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga

  :white_check_mark: 89 packages built:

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
- tests.devShellTools.nixos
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
