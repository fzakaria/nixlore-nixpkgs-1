From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cups-2.4.7 (as dependency of steam-run)
Date: Mon, 12 Feb 2024 15:51:10 +0000
Message-ID: <288321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288321
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build steam-run

### Build log
```
checking for default print user... nobody
checking for default print group... not found, using "nobody"
checking for default system groups... "root"
configure: creating ./config.status
./config.status: line 527: 0a1,146: command not found
./config.status: line 528: syntax error near unexpected token `newline'
./config.status: line 528: `> # This file is a shell script that caches the results of configure'
error: build of '/nix/store/62csyg6gayxcl6kxpvf3rxcn6b1hc580-cups-2.4.7.drv' on 'ssh://nix-builder@192.168.0.22' failed: builder for '/nix/store/62csyg6gayxcl6kxpvf3rxcn6b1hc580-cups-2.4.7.drv' failed with exit code 1;
       last 10 log lines:
       > checking for Avahi client... yes
       > checking for libapparmor... checking for libsystemd... yes
       > checking for systemd/sd-journal.h... yes
       > checking for default print user... nobody
       > checking for default print group... not found, using "nobody"
       > checking for default system groups... "root"
       > configure: creating ./config.status
       > ./config.status: line 527: 0a1,146: command not found
       > ./config.status: line 528: syntax error near unexpected token `newline'
       > ./config.status: line 528: `> # This file is a shell script that caches the results of configure'
       For full logs, run 'nix log /nix/store/62csyg6gayxcl6kxpvf3rxcn6b1hc580-cups-2.4.7.drv'.
error: builder for '/nix/store/62csyg6gayxcl6kxpvf3rxcn6b1hc580-cups-2.4.7.drv' failed with exit code 1;
       last 10 log lines:
       > checking for Avahi client... yes
       > checking for libapparmor... checking for libsystemd... yes
       > checking for systemd/sd-journal.h... yes
       > checking for default print user... nobody
       > checking for default print group... not found, using "nobody"
       > checking for default system groups... "root"
       > configure: creating ./config.status
       > ./config.status: line 527: 0a1,146: command not found
       > ./config.status: line 528: syntax error near unexpected token `newline'
       > ./config.status: line 528: `> # This file is a shell script that caches the results of configure'
       For full logs, run 'nix log /nix/store/62csyg6gayxcl6kxpvf3rxcn6b1hc580-cups-2.4.7.drv'.
error: 1 dependencies of derivation '/nix/store/znc4iagkhcmfs1i75000hpp62m1jk6rd-gtk+-2.24.33.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v54g531sx3x4zc4dffz4ixg8k8jfd3q8-gtk+3-3.24.39.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jmnhbsjhhh29p9d8gy6d0labmfr7gq27-libdbusmenu-gtk2-16.04.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/argijddkx8q9gj11impb1jsg2wgwzgl6-libindicator-gtk2-12.10.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vmmfifk7xqxcl2s9ry7mmic4s388n0xh-qtbase-5.15.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/616cz0f41fcvqdzi7k86ymzs9jjh6zvn-smpeg-0.4.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6yhim6qn0mfvlhzshfjc3q7ppycxskpx-SDL_mixer-1.2.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/wirzncrbxdbwnbph05skn2dhj5z7zcs6-libappindicator-gtk2-12.10.1+20.10.20200706.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3bs7vq73a88crrvmv7gwha15vyfa7q8c-qmake-hook.drv' failed to build
error: 2 dependencies of derivation '/nix/store/09x8xclb72irwc0ddy994hvvd2ffa43c-qttools-5.15.12.drv' failed to build
error: 2 dependencies of derivation '/nix/store/b0lv94r1qh322k3vaprakahfj8xhy8gs-qttranslations-5.15.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/wdqqca4dsgxiqs0a9f22jzfdq3073rma-qtbase-5.15.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k3zzd13bj922aywdsc9svlkbp3z2bimr-qmake-hook.drv' failed to build
error: 2 dependencies of derivation '/nix/store/i49di3gh8w4hyix86vpfa3r6f7i5pch2-qtsvg-5.15.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/xhq28mz6wsfnymz60v895pg721cwgcbn-qtdeclarative-5.15.12.drv' failed to build
error: 2 dependencies of derivation '/nix/store/0mjf3lx21qsq5bh6aa8dp4g0qf6v74aw-qtquickcontrols-5.15.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/w77yrp659vgnirrw1i6xv00rbhb2ihxv-qtwebchannel-5.15.12.drv' failed to build
error: 5 dependencies of derivation '/nix/store/0fjza8886dr1lglmyaic880rq3bllryd-python3.11-PyQt5-5.15.9.drv' failed to build
error: 3 dependencies of derivation '/nix/store/3jc1ya47qc42540ksk6526wqshmjqsaf-qtwayland-5.15.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i65alfpzxzcx3ddr1y53djsj2i7y6vgc-python3-3.11.6-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/jh8q886izg1hn0x8k1p7g7zr8c1a64s2-wrap-qt5-apps-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/1d9jr2z1lfra9d33ii9sldrsx6asqmwc-ffado-2.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ahhn6k8czycmkkgl8864chm5xn6kdrfw-pipewire-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1xr53mzsj3bh99j955rvv8aixk5k6132-SDL2-2.28.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/97g1nzvkaq87py3pihpw9j9wzc7pkmh7-openal-soft-1.23.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n3rnl0kl48rlrrq2m7zyxafb16rmyp2p-SDL2_image-2.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iszv87qx896lff3qyjxqlnm4w2r0mlsq-SDL2_ttf-2.20.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/awrmpyjxjrsgv9qn0lwlxnz7dlyqvs1n-ffmpeg-6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z57dxaxs4q0hvrbny7k4n82721sw77k5-smpeg2-unstable-2022-05-26.drv' failed to build
error: 2 dependencies of derivation '/nix/store/yb3fckykp0glxjj1j74b452szi5f9vc0-SDL2_mixer-2.6.3.drv' failed to build
error: 14 dependencies of derivation '/nix/store/ml447wn71m8gm74mapww0nnk7n2hrviy-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/asgrz4hgx7pppc05khayscykpamvsry2-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibg1syhwag5q5jrzvdr4m6jx7jdhais7-steam-run-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/apyzcqiq6kjbxh0bspxkrm018mkfgwmr-steam-run.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11.4213.7612e0f25723`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-23.11-small, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgs2211-22.11-small, nixpkgs2305-23.05-small, nixpkgs2311-23.11-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288321
