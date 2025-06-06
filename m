From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 06 Jun 2025 01:50:34 +0000
Message-ID: <402102.c2947733217@nixpkgs.nixlore.dev>
In-Reply-To: <402102@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#issuecomment-2947733217
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on the first branch (`nom build github:quantenzitrone/nixpkgs/xorg-migrate-unstable-base#xorg.lndir`), I get errors about implicit function declarations not being supported in C99 and later. Building the second branch (`nom build github:quantenzitrone/nixpkgs/xorg-migrate-unstable-base-fixed#xorg.lndir`) succeeds.

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`
 ```
