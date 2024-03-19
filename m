From: "bbbenji" <bbbenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.66.4 -> 3.66.5
Date: Tue, 19 Mar 2024 13:28:37 +0000
Message-ID: <294481.c2007180129@nixpkgs.nixlore.dev>
In-Reply-To: <294481@nixpkgs.nixlore.dev>
References: <294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294481#issuecomment-2007180129
X-GitHub-Login: bbbenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I updated the channel then attempted a rebuild, but it still failed. I also have no idea what I am doing now,
 regarding channels.

```
benji@nixos ~/nixos-config (master) [1]> sudo nix-channel --update
this derivation will be built:
  /nix/store/q56fv0adjm5wvwid0d123c98nh8a6w9v-nixos-hardware.drv
building '/nix/store/q56fv0adjm5wvwid0d123c98nh8a6w9v-nixos-hardware.drv'...
unpacking channels...
benji@nixos ~/nixos-config (master)> sudo nixos-rebuild switch
building the system configuration...
error: builder for '/nix/store/fyckd1rhcrcg0xk3vazraahbh1gvmbs9-filezilla-3.66.5.drv' failed with exit code 1;
       last 10 log lines:
       > checking that generated files are newer than configure... done
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating config.h
       > config.status: executing depfiles commands
       > config.status: executing libtool commands
       > checking pkg-config is at least version 0.9.0... yes
       > checking for libfilezilla >= 0.46.0... no
       > configure: error: libfilezilla not found: Requested 'libfilezilla >= 0.46.0' but version of libfilezilla is 0.45.0
       > You may find new versions of libfilezilla at https://lib.filezilla-project.org/. You can download it from https://lib.filezilla-project.org/
       For full logs, run 'nix log /nix/store/fyckd1rhcrcg0xk3vazraahbh1gvmbs9-filezilla-3.66.5.drv'.
error: 1 dependencies of derivation '/nix/store/c1lx408x4rn9sbawxdh6n4nn11qwgymw-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/741mcmgndzfilvdd1sk1g744ipwp4bj2-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sph4x3rnqpfn39k8kwa99g8mcw17d7dy-nixos-system-nixos-23.11.20240311.ddcd759.drv' failed to build
```
