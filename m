From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 20:31:24 +0000
Message-ID: <326745.c2227475219@nixpkgs.nixlore.dev>
In-Reply-To: <326745@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#issuecomment-2227475219
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 326745` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- openscap

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

openscap:

got build log for '/nix/store/m5h06n6x1309nr7wi63g3dch7b161ap0-openscap-1.3.10' from 'daemon'
When evaluating attribute ‘openscap’:
warning: unused-argument
Unused argument: `python3Packages`.
Near pkgs/by-name/op/openscap/package.nix:19:3:
```
   |
19 |   python3Packages,
   |   ^
```
