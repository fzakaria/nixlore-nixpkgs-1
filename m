From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vistafonts`: derivation name doesn't match attribute name
Date: Tue, 24 Sep 2024 02:13:03 +0000
Message-ID: <344100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344100
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`pkgs.vistafonts` installs a package called `vista-fonts`. Because it is a nonfree package, some configurations require specifying nonfree packages, so a user may have to have one bit to install `vistafonts` and another bit elsewhere to allow installing `vista-fonts`, which is confusing because the user does not have `vista-fonts`, the user has `vistafonts`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344100
