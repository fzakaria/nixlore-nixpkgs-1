From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 97.0.352 -> 98.2.365
Date: Mon, 06 May 2024 11:26:32 +0000
Message-ID: <308815.rc1590886128@nixpkgs.nixlore.dev>
In-Reply-To: <308815.rc1590771226@nixpkgs.nixlore.dev>
References: <308815@nixpkgs.nixlore.dev> <308815.rc1590771226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308815#discussion_r1590886128
X-GitHub-Login: GrimmTheShrimp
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

Why is this? The line at https://github.com/NixOS/nixpkgs/blob/9863d8c74a959d73df0c495a55097f804f7b379d/pkgs/by-name/th/the-powder-toy/package.nix#L2 means the package behaves identical after the update as it did before (in regards to .override which as far as i understood is the motivation) even without listing in all-packages.nix, so why should it still be listed in all-packages.nix?
