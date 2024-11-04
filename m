From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pureref
Date: Mon, 04 Nov 2024 05:27:41 +0000
Message-ID: <353581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353581
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build via `nix-shell -p pureref`
2. `hash mismatch in fixed-output derivation` error

### Build log
```
these 5 derivations will be built:
  /nix/store/j6l5zssx7qiwan39q5w44k579c4wwflm-PureRef-1.11.1_x64.Appimage.drv
  /nix/store/31xlc73446ydi4rmhzc225jnjqkcwd0b-pureref-1.11.1-extracted.drv
  /nix/store/g7h6vi4hrar2zps1wqpxci1syc72p8iv-pureref-1.11.1-init.drv
  /nix/store/n9hgg845npfgn7fsnm1zmgkf4gv5f79v-pureref-1.11.1-bwrap.drv
  /nix/store/5p4mjmr2704yks7w8cqdkjv3djqqgq0r-pureref-1.11.1.drv
building '/nix/store/j6l5zssx7qiwan39q5w44k579c4wwflm-PureRef-1.11.1_x64.Appimage.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
error: hash mismatch in fixed-output derivation '/nix/store/j6l5zssx7qiwan39q5w44k579c4wwflm-PureRef-1.11.1_x64.Appimage.drv':
         specified: sha256-da/dH0ruI562JylpvE9f2zMUSJ56+T7Y0xlP/xr3yhY=
            got:    sha256-47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=
error: 1 dependencies of derivation '/nix/store/31xlc73446ydi4rmhzc225jnjqkcwd0b-pureref-1.11.1-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g7h6vi4hrar2zps1wqpxci1syc72p8iv-pureref-1.11.1-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n9hgg845npfgn7fsnm1zmgkf4gv5f79v-pureref-1.11.1-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5p4mjmr2704yks7w8cqdkjv3djqqgq0r-pureref-1.11.1.drv' failed to build
```
### Notify maintainers

@ElnuDev

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.1, NixOS, 24.05 (Uakari), 24.05.6122.080166c15633`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixpkgs, unstable"`
 - channels(adam): `"nixos-23.05-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353581
