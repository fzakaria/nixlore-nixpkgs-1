From: "lcx12901" <lcx12901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: snapper-0.11.1
Date: Thu, 01 Aug 2024 01:51:28 +0000
Message-ID: <331417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331417
X-GitHub-Login: lcx12901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build snapper-0.11.1

### Build log
```
> checking for chsnap... /sbin/chsnap
> checking for cp... /nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin/cp
> checking for touch... /nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin/touch
> checking for rm... /nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin/rm
> checking for diff... /nix/store/fy6s9lk05yjl1cz2dl8gs0sjrd6h9w5f-diffutils-3.10/bin/diff
> checking for chattr... /usr/bin/chattr
> checking for lvcreate... /sbin/lvcreate
> checking for lvremove... /sbin/lvremove
> checking for lvs... /sbin/lvs
> checking for lvchange... /sbin/lvchange
> checking for lvm... /sbin/lvm
> checking for lvrename... /sbin/lvrename
> checking for btrfs_read_and_process_send_stream in -lbtrfs... yes
> checking for btrfs/version.h... yes
> checking for libmount/libmount.h... yes
> checking pkg-config is at least version 0.9.0... yes
> checking for dbus-1... yes
> checking for libxml-2.0... yes
> checking for json-c... yes
> checking for zlib... no
> configure: error: Package requirements (zlib) were not met:
>
> No package 'zlib' found
>
> Consider adjusting the PKG_CONFIG_PATH environment variable if you
> installed software in a non-standard prefix.
>
> Alternatively, you may set the environment variables ZLIB_CFLAGS
> and ZLIB_LIBS to avoid the need to call pkg-config.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.9.8-zen1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.23.3`
- nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331417
