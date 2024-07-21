From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Sun, 21 Jul 2024 21:51:54 +0000
Message-ID: <304918.rc1685818492@nixpkgs.nixlore.dev>
In-Reply-To: <304918.rc1685801375@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.rc1685801375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1685818492
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -529,6 +529,8 @@ with pkgs;
>  
>    coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
>  
> +  cope = callPackage ../tools/misc/cope { };
> +

that line was removed and default.nix was moved to pkgs/by-name/co/cope/package.nix
