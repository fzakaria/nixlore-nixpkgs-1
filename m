From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Pureref
Date: Sat, 17 Aug 2024 14:05:01 +0000
Message-ID: <335376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, when I want to install the pureref, I get an error like this. When I execute the command specified in the error, I continue to get the same error.

### Build log:

```
[ramzo@nixos:/etc/nixos]$ nix-store --add-fixed sha256 /home/ramzo/PureRef-2.0.0_x64.appimage 
/nix/store/apnnd6bp9iac9wn2sxf049vcpvg62bmp-PureRef-2.0.0_x64.appimage
```

```
[ramzo@nixos:/etc/nixos]$ sudo nixos-rebuild switch
these 19 derivations will be built:
---
***
Unfortunately, we cannot download file PureRef-1.11.1_x64.Appimage automatically.
Please go to https://www.pureref.com/download.php to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage
or
  nix-prefetch-url --type sha256 file:///path/to/PureRef-1.11.1_x64.Appimage

***

error: builder for '/nix/store/ga1h6s2d74xr313cibgly2fig8kbsqfa-PureRef-1.11.1_x64.Appimage.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zcb97l11icjw2mdb8g15m84azxh7szcz-pureref-1.11.1-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9ricq9ms4x7823rc5ncin025gqs1gfn7-pureref-1.11.1-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dwpx4yrhxjlbqxdxpadmfbn81014i3sm-pureref-1.11.1-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jcsrgci6a7czc0k78lg3myz3apz1y978-pureref-1.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rsppfl8x4a2qn2gn8k5vhx6l9qmxy84x-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mfw81fkb4gvqdhxy5jmlpq3j7d7dgpcq-nixos-system-nixos-23.11.7777.7144d6241f02.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335376
