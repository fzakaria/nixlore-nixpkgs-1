From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: add optional dependencies
Date: Wed, 25 Sep 2024 13:04:45 +0000
Message-ID: <343267.rc1775194241@nixpkgs.nixlore.dev>
In-Reply-To: <343267.rc1774900745@nixpkgs.nixlore.dev>
References: <343267@nixpkgs.nixlore.dev> <343267.rc1774900745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343267#discussion_r1775194241
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
> @@ -39,10 +50,30 @@ buildPythonPackage rec {
>      shapely
>    ];
>  
> +  optional-dependencies = {
> +    all = [
> +      psycopg

Ty, done!
