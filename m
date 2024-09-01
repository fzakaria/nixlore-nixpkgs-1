From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 01 Sep 2024 16:12:45 +0000
Message-ID: <326374.rc1740155780@nixpkgs.nixlore.dev>
In-Reply-To: <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1740155780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -151,13 +140,9 @@ stdenv.mkDerivation rec {
> [...]
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ];
> -    # "minecraft-launcher will fail on NixOS for minecraft versions >1.19
> -    # try prismlauncher or atlauncher instead"
> -    broken = true;
>    };
>  
>    passthru = {

passthru is to be placed before meta.
