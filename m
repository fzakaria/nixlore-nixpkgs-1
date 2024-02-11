From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freecad, medfile errors
Date: Sun, 11 Feb 2024 03:13:21 +0000
Message-ID: <287922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287922
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *freecad*

### Build log
```
error: builder for '/nix/store/r0my79is3mizsx85yyxqfyj6g73i4a5h-med-4.1.1.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying http://files.salome-platform.org/Salome/other/med-4.1.1.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   315    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download med-4.1.1.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/r0my79is3mizsx85yyxqfyj6g73i4a5h-med-4.1.1.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/fx0326vjig8imd1lgm1d9zv8swvzxgl1-medfile-4.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n1w8xgw97840hvvx9na83qbfdrjbzdkc-freecad-0.21.2.drv' failed to build
mdsymbol-0.5-tex> building '/nix/store/93p3p232ygvz67yx9r8sy4zj3jxb8hwa-mdsymbol-0.5-tex.drv'
mecaso-1.0-tex> building '/nix/store/r0k7ccgbiqi71a9ywf7nwmwj14khb7c0-mecaso-1.0-tex.drv'
media9.r64047.tar.xz> building '/nix/store/9hlvjg42ndzq5l7qbcpg7a98v04lhvn5-media9.r64047.tar.xz.drv'
medstarbeamer.r38828.tar.xz> building '/nix/store/8z303a909wk094aicn26636spvywbjvc-medstarbeamer.r38828.tar.xz.drv'
meetingmins.r31878.tar.xz> building '/nix/store/kkhd6m3j0z4qa6fp84ivis97rdk6awf2-meetingmins.r31878.tar.xz.drv'
error: 1 dependencies of derivation '/nix/store/kdsks0z7gwxv378byb4bbwq348ahrnyz-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1a1rq5m1jxpfmjq560rsfb03k6xxxyx-home-manager-generation.drv' failed to build
membranecomputing.r64627.tar.xz> building '/nix/store/3h48jmiw9hjivpg3n092kjdy8drp28z4-membranecomputing.r64627.tar.xz.drv'
memexsupp.r15878.tar.xz> building '/nix/store/w2lxkz14ih09lbrq7njdnqn4gg6rs86q-memexsupp.r15878.tar.xz.drv'
error: 1 dependencies of derivation '/nix/store/3ydmkd6hplqz71nr4llw1gsq0pxajay5-unit-home-manager-novaviper.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ig0ax23bkx0xl96w0rmjih9gwxdpkfbn-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hffnswz3mwlfy8p1wqw05ys63yq0qhfz-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y8mx7ffqlavj2apxzwdh15psa7ahydr9-nixos-system-yoganova-24.05.20240207.f8e2ebd.drv' failed to build
┏━ 1 Errors:
 ⋮
┃       │           │  │           ├─ ⏸ media9-1.25-tex
┃       │           │  │           │  ┌─ ⏵ media4svg.r64686.tar.xz ⏱ 22s
┃       │           │  │           ├─ ⏸ media4svg-0.13-tex
┃       │           │  │        ┌─ ⏸ texlive-2023-env-texmfdist
┃       │           │  │     ┌─ ⏸ texlive-2023-env
┃       │           │  │  ┌─ ⏸ asymptote-2.86
┃       │           │  ├─ ⏸ asymptote-2.86
┃       │           ├─ ⏸ texlive-combined-full-2023.20240114
┃       │           │              ┌─ ⏵ libksba-1.6.5 (buildPhase) ⏱ 2m2s
┃       │           │           ┌─ ⏸ gnupg-2.4.3
┃       │           │           │  ┌─ ⏵ binutils-2.40 (buildPhase) ⏱ 4m47s
┃       │           │           ├─ ⏸ bpftools-6.6
┃       │           │           ├─ ⏵ libgcrypt-1.10.3 (buildPhase) ⏱ 2m2s
┃       │           │        ┌─ ⏸ systemd-255.2
┃       │           │     ┌─ ⏸ pulseaudio-16.1
┃       │           │  ┌─ ⏸ qtwebengine-5.15.16
┃       │           │  │  ┌─ ⚠ med-4.1.1.tar.gz failed with exit code 1 after ⏱ 4s
┃       │           │  ├─ ⏸ medfile-4.1.1
┃       │           │  ├─ ⏵ gfortran-13.2.0 (buildPhase) ⏱ 21m40s
┃       │           ├─ ⏸ freecad-0.21.2
┃       │        ┌─ ⏸ home-manager-path
┃       │     ┌─ ⏸ activation-script
┃       │  ┌─ ⏸ home-manager-generation
┃       ├─ ⏸ unit-home-manager-novaviper.service
┃    ┌─ ⏸ system-units
┃ ┌─ ⏸ etc
┃ ⏸ nixos-system-yoganova-24.05.20240207.f8e2ebd
┣━━━ Builds                  │ Downloads
┗━ ∑ ⏵ 15 │ ✔ 1201 │ ⏸ 11372 │ ↓ 0 │ ↓ 0 │ ⏸ 90 │ ⚠ Exited after 1 build failures at 21:03:11 after 22m39s
Error:
   0: Command exited with status Exited(1)

Location:
   /build/rustc-1.75.0-src/library/core/src/convert/mod.rs:757
```
### Additional context

It seems in particular that its dependecy medfile is what's causing it to fail

### Notify maintainers
@viric
@gebner
@AndersonTorres

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/rqdf3gfjq8zh488msnv62h03kkzr308q-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287922
