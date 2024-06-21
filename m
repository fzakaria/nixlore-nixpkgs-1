From: "kallisti-dev" <kallisti-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blightmud: support aarch64-darwin
Date: Fri, 21 Jun 2024 21:36:33 +0000
Message-ID: <321605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321605
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build blightmud on arm64-darwin (unsupported system)

### Build log

command: `export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1; nix-shell -p blightmud`

full log: https://gist.github.com/erratic-pattern/90d8f97ab083f5caa575cb98d8002b5e

### Additional context

### Notify maintainers
@cpu

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
adam@Adams-MacBook-Pro:~/Code/nix-config/ > nix-shell -p nix-info --run "nix-info -m"
these 12 paths will be fetched (2.16 MiB download, 21.38 MiB unpacked):
  /nix/store/gykz8wrap5y81fav0yvh7m8d81d7i6y0-DarwinTools-1
  /nix/store/5ll62p1j9pxzvgwsimpbjfy3jwq3cva3-adv_cmds-119-locale
  /nix/store/8rxm4jzw1dddm53rpc2zdqgafadn7d5n-bash-interactive-5.2-p21
  /nix/store/jih6ds079f3gxw49bb0wvw11lm85fspz-ed-1.19
  /nix/store/x1bzwj6pz7f3ajg5y36x07b1328jzx7r-file-5.45
  /nix/store/hhc2x65zvp89lh15grqk21r6dcvifggy-gawk-5.2.2
  /nix/store/h9ywc3fm6k1l7vsc8yxiac8ks559r51g-gnu-config-2023-09-19
  /nix/store/zc9qsb0rzlw0ckhy7097frcwb4pkfx3d-gnumake-4.4.1
  /nix/store/v18l548l4cdp190f37z9670srdxl08b8-nix-info
  /nix/store/kizmwlnj40d11ixbap74c0syaqxn05wc-patch-2.7.6
  /nix/store/sf52i9wcklk5i5f2w15p0kng8dq3qqwx-stdenv-darwin
  /nix/store/gh04z99llkk2f2a6763rbv28s20gkb8w-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/gykz8wrap5y81fav0yvh7m8d81d7i6y0-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/5ll62p1j9pxzvgwsimpbjfy3jwq3cva3-adv_cmds-119-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/zc9qsb0rzlw0ckhy7097frcwb4pkfx3d-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8rxm4jzw1dddm53rpc2zdqgafadn7d5n-bash-interactive-5.2-p21' from 'https://cache.nixos.org'...
copying path '/nix/store/x1bzwj6pz7f3ajg5y36x07b1328jzx7r-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/h9ywc3fm6k1l7vsc8yxiac8ks559r51g-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/hhc2x65zvp89lh15grqk21r6dcvifggy-gawk-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jih6ds079f3gxw49bb0wvw11lm85fspz-ed-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/v18l548l4cdp190f37z9670srdxl08b8-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/gh04z99llkk2f2a6763rbv28s20gkb8w-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/kizmwlnj40d11ixbap74c0syaqxn05wc-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/sf52i9wcklk5i5f2w15p0kng8dq3qqwx-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321605
