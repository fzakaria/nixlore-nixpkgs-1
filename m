From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 97.0.352 -> 98.2.365
Date: Mon, 06 May 2024 11:45:46 +0000
Message-ID: <308815.rc1590905933@nixpkgs.nixlore.dev>
In-Reply-To: <308815.rc1590771226@nixpkgs.nixlore.dev>
References: <308815@nixpkgs.nixlore.dev> <308815.rc1590771226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308815#discussion_r1590905933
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

lua versions aren't backwards-compatible
and re: Cocoa in that case what's the point of having Cocoa as a function arg?
