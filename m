From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp, darwin.linux-builder: fix DNS resolution using libslirp on MacOS
Date: Wed, 30 Apr 2025 23:07:24 +0000
Message-ID: <398952.c2843642616@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952#issuecomment-2843642616
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398952`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- _86Box-with-roms

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 73 packages built:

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
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vagrant
- vmctl
- wrkflw
- xemu
- xemu.debug
