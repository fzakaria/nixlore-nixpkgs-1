From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdiff3
Date: Thu, 08 Feb 2024 06:39:23 +0000
Message-ID: <287160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287160
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *kdiff3*

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/qg4g5p36k7cb0hr5r8ii9bv5cy1gzvv4-kdiff3-1.10.7.tar.xz.drv':
         specified: sha256-/otpnRJM1NJjKzwnqgas7Fyqj8v4t2SM8MANektqzlA=
            got:    sha256-uj9Ky/SsdIrr78hfWcr2U9Rf6FmkjDSviZGCJKdnxeM=
error: 1 dependencies of derivation '/nix/store/rd91hdy4w519mzsq6x0j084g8nhigv91-kdiff3-1.10.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nb2km3ic3j962p4a0xkznfsyfvxgqf38-hm_gitconfig.drv' failed to build
kdgdocs-1.0-tex> building '/nix/store/p284ygwsqqa39agld6rjsx44rvpdgvn6-kdgdocs-1.0-tex.drv'
kemoticons-5.114.0.tar.xz> building '/nix/store/gi8zpjfhlp5njqpzcfk8aarfgla1vr1x-kemoticons-5.114.0.tar.xz.drv'
kerkis.r56271.tar.xz> building '/nix/store/648q8a6izl47iii5xdv06z1hz1fl7ldp-kerkis.r56271.tar.xz.drv'
kerntest.r15878.tar.xz> building '/nix/store/6icxrqng8cf0nras0wfw2qcbjhifmiks-kerntest.r15878.tar.xz.drv'
ketcindy.r58661.tar.xz> building '/nix/store/zy99ma2qadhrx9rxm8zc43yj9ryqy4xa-ketcindy.r58661.tar.xz.drv'
error: 1 dependencies of derivation '/nix/store/72afb749bind1y9j1445d3dxyw8n27kk-system-path.drv' failed to build
systeme.r66655.tar.xz> building '/nix/store/kjjbaw9z5swbp4fmzjgywcn6hi54n5f6-systeme.r66655.tar.xz.drv'
systemsettings-5.27.10.tar.xz> building '/nix/store/qkqh1qvivpwjpjm2k919kzcgsbpmzpda-systemsettings-5.27.10.tar.xz.drv'
t-angles.r15878.tar.xz> building '/nix/store/604i7xv44i41j92vzx834jjqfvjxa1k4-t-angles.r15878.tar.xz.drv'
t1utils.doc.r57972.tar.xz> building '/nix/store/shfxyialgqwd52hdycq7iyfdzdgl5662-t1utils.doc.r57972.tar.xz.drv'
t2.r47870.tar.xz> building '/nix/store/gy8y02p9bznk9l2bin2gla3wwjk8jjyx-t2.r47870.tar.xz.drv'
tabbing.r59715.tar.xz> building '/nix/store/qkvwzq2hdkd0dsrfbc6hzhsb5dn27mfl-tabbing.r59715.tar.xz.drv'
tabfigures.r25202.tar.xz> building '/nix/store/lxbk2q8rsn6gmngwl9m32pfjg0vl9dwj-tabfigures.r25202.tar.xz.drv'
error: 1 dependencies of derivation '/nix/store/5lfb4343f8fdxwwqwfbrkzis1sy8i26s-nixos-system-ryzennova-24.05.20240205.faf912b.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@peterhoeg

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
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
GitHub: https://github.com/NixOS/nixpkgs/issues/287160
