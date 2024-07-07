From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: update to python3.12, fix build
Date: Sun, 07 Jul 2024 18:50:34 +0000
Message-ID: <325292.c2212537148@nixpkgs.nixlore.dev>
In-Reply-To: <325292@nixpkgs.nixlore.dev>
References: <325292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325292#issuecomment-2212537148
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 325292` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- blender-hip: log was empty

1 package built:

- blender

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

got build log for '/nix/store/zxrj0ic262qydgqhgjksp6f66sa82g3i-blender-4.1.1' from 'daemon'
When evaluating attribute ‘blender’:
warning: unused-argument
Unused argument: `darwin`.
Near pkgs/applications/misc/blender/default.nix:19:3:
```
   |
19 |   darwin,
   |   ^
```
