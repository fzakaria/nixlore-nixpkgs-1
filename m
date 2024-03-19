From: "etrigan63" <etrigan63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_orca-slicer_1.9.1_=E2=86=92_2.0?=
Date: Tue, 19 Mar 2024 00:35:30 +0000
Message-ID: <295351.c2005478675@nixpkgs.nixlore.dev>
In-Reply-To: <295351@nixpkgs.nixlore.dev>
References: <295351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295351#issuecomment-2005478675
X-GitHub-Login: etrigan63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the current version is failing to build:
```
error: builder for '/nix/store/lr7xjvgmrn9n2gfjll1zgmb96p4dsc3m-orca-slicer-1.9.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/nyazxw72pcf2m9icb283g68li10xizwc-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3969dqapbnigkpq8km66n1rqc18ffd7m-orca-slicer-1.9.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/in716ialj87b41m5xcc3ayczgls9485x-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/airj9sk6jm961p9gjs3qhpjy01z3hzxv-nixos-system-ironforge-23.11.5441.614b4613980a.drv' failed to build
```
