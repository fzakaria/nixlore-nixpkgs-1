From: "randoragon" <randoragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxsampler-2.3.1
Date: Mon, 06 Jan 2025 13:44:18 +0000
Message-ID: <371445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371445
X-GitHub-Login: randoragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/nixos-unstable#linuxsampler`

## Build log

Build Log
```
error: builder for '/nix/store/cny74wdm3aca00xwz31wyyz3hkk8a700-linuxsampler-2.3.1.drv' failed with exit code 255;
       last 25 log lines:
       > checking for ld used by g++... ld -m elf_x86_64
       > checking if the linker (ld -m elf_x86_64) is GNU ld... yes
       > checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
       > /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep: warning: stray \ before -
       > checking for g++ option to produce PIC... -fPIC -DPIC
       > checking if g++ PIC flag -fPIC -DPIC works... yes
       > checking if g++ static flag -static works... no
       > checking if g++ supports -c -o file.o... yes
       > checking if g++ supports -c -o file.o... (cached) yes
       > checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
       > checking dynamic linker characteristics... (cached) GNU/Linux ld.so
       > checking how to hardcode library paths into programs... immediate
       > checking for flex... no
       > checking for lex... no
       > checking for bison... bison -y
       > checking whether byte ordering is bigendian... no
       > checking pkg-config is at least version 0.9.0... yes
       > checking whether g++ supports C++14 features with -std=gnu++14... yes
       > checking whether x86 architecture... yes
       > checking for mmsystem.h... no
       > checking whether UNIX98 compatible... no
       > LinuxSampler only runs on UNIX98 compatible systems, which is mandatory for
       > pthread_mutexattr_settype() call in Mutex.cpp. You may want to run
       > ./configure with environment variable HAVE_UNIX98=1 in case you think you
       > have a UNIX98 compatible system.
       For full logs, run 'nix log /nix/store/cny74wdm3aca00xwz31wyyz3hkk8a700-linuxsampler-2.3.1.drv'.
```
## Additional context

My last successful build after a flake update was on December 26th.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@infinisil  (I'm not so sure)

---

Note for maintainers: Please tag this issue in your PR.
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371445
