From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_6_13.rtl8821ce
Date: Tue, 21 Jan 2025 05:21:31 +0000
Message-ID: <375432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375432
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```
nix build github:nixos/nixpkgs#linuxPackages_6_13.rtl8821ce
```
Or if that doesn't work try with `nix repl`:
```
nix-repl> :lf github:nixos/nixpkgs
Added 16 variables.

nix-repl> :a outputs.legacyPackages.x86_64-linux
Added 23571 variables.

nix-repl> :b linuxPackages_6_13.rtl8821ce
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286077333

### Relevant log output
```console
make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: update target '__sub-make' due to: target is .PHONY
make --no-print-directory -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build \
-f /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile modules
Putting child 0x46c8b0 (__sub-make) PID 2729003 on the chain.
 Recipe of '__sub-make' is being run.
The prerequisites of 'modules' are being made.
Live child 0x46c8b0 (__sub-make) PID 2729003
GNU Make 4.4.1
Built for x86_64-pc-linux-gnu
Copyright (C) 1988-2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Reading makefiles...
Reading makefile '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile'...
Reading makefile '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Kbuild.include' (search path) (no ~ expansion)...
Reading makefile '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/subarch.include' (search path) (no ~ expansion)...
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
Reading makefile '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.compiler' (search path) (no ~ expansion)...
Reading makefile '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf' (search path) (no ~ expansion)...
Reading makefile '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/arch/x86/Makefile' (search path) (no ~ expansion)...
/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.compiler:51: not recursively expanding cc-option to export to shell function
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
mkdir: cannot create directory ‘.tmp_2729018’: Read-only file system
/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.compiler:51: not recursively expanding cc-option to export to shell function
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
mkdir: cannot create directory ‘.tmp_2729021’: Read-only file system
/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.compiler:51: not recursively expanding cc-option to export to shell function
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
mkdir: cannot create directory ‘.tmp_2729024’: Read-only file system
```
### Additional context

Contrast this with `linuxPackages_6_12.rtl8821ce` (which builds fine):
```
make[1]: Entering directory '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/build'
/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/Makefile:224: update target '__sub-make' due to: target is .PHONY
make --no-print-directory -C /nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/build \
-f /nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/Makefile modules
Putting child 0x471b00 (__sub-make) PID 2732080 on the chain.
 Recipe of '__sub-make' is being run.
The prerequisites of 'modules' are being made.
Live child 0x471b00 (__sub-make) PID 2732080
GNU Make 4.4.1
Built for x86_64-pc-linux-gnu
Copyright (C) 1988-2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Reading makefiles...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/Makefile'...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/Kbuild.include' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/subarch.include' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/Makefile.compiler' (search path) (no ~ expansion)...
Reading makefile 'include/config/auto.conf' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/arch/x86/Makefile' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/Makefile.extrawarn' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/Makefile.debug' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/Makefile.btf' (search path) (no ~ expansion)...
Reading makefile '/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source/scripts/Makefile.gcc-plugins' (search path) (no ~ expansion)...
Reading makefile 'arch/x86/include/generated/asm/.orc_hash.h.cmd' (search path) (don't care) (no ~ expansion)...
Using jobserver controller fifo:/tmp/nix-shell-2374622-0/nix-shell.wF7YSf/GMfifo2732059
Updating makefiles....
Makefile 'include/config/auto.conf' might loop; not remaking it.
```
For some reason `nix build` doesn't seem to even try anymore:
```
$ nix build -L github:nixos/nixpkgs#linuxPackages_6_13.rtl8821ce
error: some outputs of '/nix/store/64hcyld673d4wwmcxm9p3d9q4m2ia7r0-rtl8821ce-6.13-unstable-2024-03-26.drv' are not valid, so checking is not possible
```
But `nix repl` can still reproduce this:
```
nix-repl> :lf github:nixos/nixpkgs
Added 16 variables.

nix-repl> :a outputs.legacyPackages.x86_64-linux
Added 23571 variables.

nix-repl> :b linuxPackages_6_13.rtl8821ce
error: builder for '/nix/store/64hcyld673d4wwmcxm9p3d9q4m2ia7r0-rtl8821ce-6.13-unstable-2024-03-26.drv' failed with exit code 2;
       last 25 log lines:
       > mkdir: cannot create directory '.tmp_98': Permission denied
       > mkdir: cannot create directory '.tmp_101': Permission denied
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250120.7ceed4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/x46a0a227r8y8bqvld0d4hhxazlwsf3x-source`

(on 6.12.9; can't upgrade due to this build failure)

### Notify maintainers

@hhm0 @Defelo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375432
