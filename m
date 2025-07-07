From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unityhub: drop 2019 support to fix build, 3.12.1 -> 3.13.1
Date: Mon, 07 Jul 2025 15:24:24 +0000
Message-ID: <422785.rc2190398333@nixpkgs.nixlore.dev>
In-Reply-To: <422785.patch.1d1c808e2851@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev> <422785.patch.1d1c808e2851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785#discussion_r2190398333
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16309,8 +16309,6 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> -  unityhub = callPackage ../development/tools/unityhub { };
> -

Did you mean to remove unityhub from this file?
