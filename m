From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: arj
Date: Thu, 02 Jan 2025 20:23:55 +0000
Message-ID: <370361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370361
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build github:NixOS/nixpkgs/88195a94#arj`

## Build log

Build Log
```
note: keeping build directory '/var/tmp/nix-build-arj-3.10.22.drv-4'
error: builder for '/nix/store/x2ffcp8db6dbp6hy41pvyzsrh8hkiszl-arj-3.10.22.drv' failed with exit code 2;
       last 25 log lines:
> gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/file_reg.o file_reg.c
> gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/decode.o decode.c
> gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/encode.o encode.c
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241213.3566ab7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/frontear/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/frontear/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/frontear/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/smghprxmwyp707kqljlm4fsxm7h5wd72-lix-2.91.1/share`
 - nixpkgs: `/nix/store/haa4yg8jy1pv2qdpai4ps0phyg7qpsnz-input-farm/nixpkgs`
```
## Notify maintainers

@svanderburg
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370361
