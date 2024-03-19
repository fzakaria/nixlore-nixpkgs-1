From: "bbbenji" <bbbenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.66.4 -> 3.66.5
Date: Tue, 19 Mar 2024 09:13:58 +0000
Message-ID: <294481.c2006438931@nixpkgs.nixlore.dev>
In-Reply-To: <294481@nixpkgs.nixlore.dev>
References: <294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294481#issuecomment-2006438931
X-GitHub-Login: bbbenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting this error. I can do a temporary install, but not rebuild.

```
benji@nixos ~> nixos-rebuild boot --upgrade
unpacking channels...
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
error: 1 dependencies of derivation '/nix/store/aafkwl4f86ixjanab10lmr5bhsa8kd83-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bjmimxqqcm6vjip3cwvmkciavbdw1s6k-nixos-system-nixos-23.11.20240311.ddcd759.drv' failed to build
```
