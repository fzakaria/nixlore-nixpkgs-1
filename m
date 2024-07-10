From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materialx: move to python3Packages
Date: Wed, 10 Jul 2024 10:59:21 +0000
Message-ID: <326041.c2220204080@nixpkgs.nixlore.dev>
In-Reply-To: <326041@nixpkgs.nixlore.dev>
References: <326041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326041#issuecomment-2220204080
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 326041` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- blender-hip: log was empty

6 packages built:

- blender
- materialx (python312Packages.materialx)
- openusd
- python311Packages.materialx
- python311Packages.openusd
- python312Packages.openusd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

blender-hip:

warning: unused-argument
Unused argument: `darwin`.
Near pkgs/applications/misc/blender/default.nix:19:3:
```
   |
19 |   darwin,
   |   ^
```
blender:

got build log for '/nix/store/p8kii2a4sbzxl9cy26rv4prvyviqplm2-blender-4.1.1' from 'daemon'
When evaluating attribute ‘blender’:
warning: unused-argument
Unused argument: `darwin`.
Near pkgs/applications/misc/blender/default.nix:19:3:
```
   |
19 |   darwin,
   |   ^
```
