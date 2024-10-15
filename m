From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: materialgram
Date: Tue, 15 Oct 2024 19:37:49 +0000
Message-ID: <348867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348867
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix flake update`
2. `home-manager switch --flake`

### Build log
```
┏━ 1 Errors: 
┃ error: builder for '/nix/store/n75nk4d2drbd8in7kzfvwcalj5wsjldx-materialgram-5.6.1.1.drv' failed with exit code 1;
┃        last 10 log lines:
┃        >                  from /build/source/build/cmake/external/kcoreaddons/org.kde.KIOFuse.VFS.h:14,
┃        >                  from /build/source/build/cmake/external/kcoreaddons/org.kde.KIOFuse.VFS.cpp:12:
┃        > /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qchar.h:66:2: error: #error This macro has been removed in Qt 6.8.
┃        >    66 | #error This macro has been removed in Qt 6.8.
┃        >       |  ^~~~~
┃        > [42/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/cppgir.cpp.o
┃        > [43/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/repository.cpp.o
┃        > [44/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/function.cpp.o
┃        > [45/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/genns.cpp.o
┃        > ninja: build stopped: subcommand failed.
┃        For full logs, run 'nix log /nix/store/n75nk4d2drbd8in7kzfvwcalj5wsjldx-materialgram-5.6.1.1.drv'.
```
### Additional context

why 😭

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 ~ 𝑠𝑛𝑜𝑤𝑦 𝑝𝑙𝑎𝑐𝑒, 𝑓𝑢𝑙𝑙 𝑜𝑓 𝑓𝑙𝑎𝑘𝑒𝑠! 

╭──╴ on NixOS 24.11.0 ❄️  
┆ ~ 
╰─> nix-info -m                                                                                                                                                                                                                                                                                                                                                                                      ❲✓ ❳ at ❗ 19:37 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`


╭──╴ on NixOS 24.11.0 ❄️  
┆ ~ 
╰─>                                                                                                                                                                                                                                                                                                                                                                                           was 5s ❲✓ ❳ at ❗ 19:37 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348867
