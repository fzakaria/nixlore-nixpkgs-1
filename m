From: "aidan-gibson" <aidan-gibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: catdvi
Date: Wed, 06 Dec 2023 00:35:10 +0000
Message-ID: <272384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272384
X-GitHub-Login: aidan-gibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix profile install nixpkgs#catdvi`

### Build log

```
nix log /nix/store/nwsgp8y64mmc14yavy71viz8fbp0glmr-catdvi-0.14.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/nwsgp8y64mmc14yavy71viz8fbp0glmr-catdvi-0.14.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/66chmlx176mch5q5kzqkhf9grhbgx2d8-catdvi-0.14.tar.bz2
source root is catdvi-0.14
setting SOURCE_DATE_EPOCH to timestamp 1038162900 of file catdvi-0.14/MD5SUMS
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/kgwdg0hh48p5q1f7jsh555l9vnpa28ip-03_kpathsea_version_string_declaration.diff
patching file kpathsea.c
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/f0x6b14z5n24q6jngj3zv54ax1jfmnrm-catdvi-0.14
creating cache ./config.cache
checking for gcc... clang
checking whether the C compiler (clang  ) works... no
configure: error: installation or configuration problem: C compiler cannot create executables.
```

### Additional context

builds fine on NixOS, not on darwin.

### Notify maintainers

@xworld21 
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
these 24 paths will be fetched (3.52 MiB download, 27.75 MiB unpacked):
  /nix/store/ww2aj2qyn7mpd6pizy8ik22bdpzivf03-DarwinTools-1
  /nix/store/3h3xsrfkadkm34f0316k18la5f1mchak-adv_cmds-119-locale
  /nix/store/7aiqcq3qjyy3cx3c2qafcv1q559hgbbc-apple-framework-CoreFoundation-11.0.0
  /nix/store/xhvxpfkb3xmicav5wdx9xfyiaw452mbl-bash-interactive-5.2-p15
  /nix/store/4bgdhphfw1qamhssjjci350yif37wjjh-bzip2-1.0.8
  /nix/store/dq6dsprg57r5wqlc4yzcnkbfxdhfcd3f-bzip2-1.0.8-bin
  /nix/store/94j70ziq1zp2mj0fs2fzi49j7q3mdhba-diffutils-3.10
  /nix/store/5n4h9yg0liw0xmzh8kl9cn7f9qsncnyl-ed-1.19
  /nix/store/ckbx2qla8zxic5k2d549qdhkbwrpa4q6-file-5.45
  /nix/store/zr6klxfjzpdr2674ly1f4fix7ig57mjr-findutils-4.9.0
  /nix/store/blggp459hvq6swvr8nlxblkdn7ayw8y7-gawk-5.2.2
  /nix/store/hx7fy0n0lk0l7sd60rrmcknqjnbf7403-gnu-config-2023-09-19
  /nix/store/6kxdgmbgwdq4y42r9qhgdky312v5d7x0-gnumake-4.4.1
  /nix/store/nddzbf5pifm77kksh25xwiy2g9kqqm9f-gnused-4.9
  /nix/store/g9z0hg6snhg5834p14yw4bx6ilcffr8b-gnutar-1.35
  /nix/store/6g3nq5hply5p2v3xzlg0i9qqgzr30w1d-gzip-1.13
  /nix/store/bj25mj5bpvbx03gqzf7hbpk6n7w4khr6-libobjc-11.0.0
  /nix/store/ngbvqkdnz9yaxmf9qc1lpyr05ya9g1k4-nix-info
  /nix/store/j34fimsig5s1zsf2f5dkw9a8sv5zpskg-patch-2.7.6
  /nix/store/hs1qyz83wvg0gdsvv2lr6v4wn82c1d89-readline-8.2p1
  /nix/store/2a1pjx5crgygz7wbvl1lmp49n6apfp8r-stdenv-darwin
  /nix/store/6h54f48n0grh78qqsys2hp0mcvqr25mv-update-autotools-gnu-config-scripts-hook
  /nix/store/3hgzwkggdn5pcl7d0p46h5jb24jdndqx-xz-5.4.4
  /nix/store/96bznf6bjdghshgj3a2hm16gk3nngbcx-xz-5.4.4-bin
copying path '/nix/store/ww2aj2qyn7mpd6pizy8ik22bdpzivf03-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/3h3xsrfkadkm34f0316k18la5f1mchak-adv_cmds-119-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/6kxdgmbgwdq4y42r9qhgdky312v5d7x0-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nddzbf5pifm77kksh25xwiy2g9kqqm9f-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/bj25mj5bpvbx03gqzf7hbpk6n7w4khr6-libobjc-11.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4bgdhphfw1qamhssjjci350yif37wjjh-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/3hgzwkggdn5pcl7d0p46h5jb24jdndqx-xz-5.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zr6klxfjzpdr2674ly1f4fix7ig57mjr-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/blggp459hvq6swvr8nlxblkdn7ayw8y7-gawk-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g9z0hg6snhg5834p14yw4bx6ilcffr8b-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/6g3nq5hply5p2v3xzlg0i9qqgzr30w1d-gzip-1.13' from 'https://cache.nixos.org'...
copying path '/nix/store/hs1qyz83wvg0gdsvv2lr6v4wn82c1d89-readline-8.2p1' from 'https://cache.nixos.org'...
copying path '/nix/store/5n4h9yg0liw0xmzh8kl9cn7f9qsncnyl-ed-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/hx7fy0n0lk0l7sd60rrmcknqjnbf7403-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/94j70ziq1zp2mj0fs2fzi49j7q3mdhba-diffutils-3.10' from 'https://cache.nixos.org'...
copying path '/nix/store/ckbx2qla8zxic5k2d549qdhkbwrpa4q6-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/dq6dsprg57r5wqlc4yzcnkbfxdhfcd3f-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6h54f48n0grh78qqsys2hp0mcvqr25mv-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/j34fimsig5s1zsf2f5dkw9a8sv5zpskg-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7aiqcq3qjyy3cx3c2qafcv1q559hgbbc-apple-framework-CoreFoundation-11.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/96bznf6bjdghshgj3a2hm16gk3nngbcx-xz-5.4.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xhvxpfkb3xmicav5wdx9xfyiaw452mbl-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
copying path '/nix/store/ngbvqkdnz9yaxmf9qc1lpyr05ya9g1k4-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/2a1pjx5crgygz7wbvl1lmp49n6apfp8r-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/7g8wbm1z6948x0qma4hzkkb9a3xys76w-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272384
