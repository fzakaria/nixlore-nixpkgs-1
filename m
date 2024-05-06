From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 97.0.352 -> 98.2.365
Date: Mon, 06 May 2024 09:41:43 +0000
Message-ID: <308815.rc1590771226@nixpkgs.nixlore.dev>
In-Reply-To: <308815.patch.c211e655ef21@nixpkgs.nixlore.dev>
References: <308815@nixpkgs.nixlore.dev> <308815.patch.c211e655ef21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308815#discussion_r1590771226
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37516,11 +37516,6 @@ with pkgs;
>  
>    tcl2048 = callPackage ../games/tcl2048 { };
>  
> -  the-powder-toy = callPackage ../games/the-powder-toy {
> -    lua = lua5_1;
> -    inherit (darwin.apple_sdk.frameworks) Cocoa;
> -  };
> -

This should not be removed, rather the path should be changed to `../by-name/th/the-powder-toy/package.nix`

(Though it now uses lua 5.2, so should likely be pinned to that.)
