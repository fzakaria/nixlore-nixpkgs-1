From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 20:40:18 +0000
Message-ID: <334206.rc1714343360@nixpkgs.nixlore.dev>
In-Reply-To: <334206.rc1714333083@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.rc1714333083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714343360
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20960,10 +20960,6 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL IOKit;
>    };
>  
> -  irrlichtmt = callPackage ../development/libraries/irrlichtmt {
> -    inherit  (darwin.apple_sdk.frameworks) Cocoa Kernel;
> -  };
> -

Okay, there is [an out‐of‐tree user](https://github.com/lizelive/minetest-nix/blob/11dc2be18e6ded7b7ec9ce6a4d0f3d414587e46c/package/minetest.nix), although it might be broken for other reasons.

If it wouldn’t be too much trouble to just add a `throw "irrlichtmt was removed because blah blah blah";`, it’d be best practice to do so.
