From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fit-trackee: 0.8.5 -> 0.8.6
Date: Sun, 18 Aug 2024 22:04:10 +0000
Message-ID: <335683.rc1721073046@nixpkgs.nixlore.dev>
In-Reply-To: <335683.patch.b7abe4e26b54@nixpkgs.nixlore.dev>
References: <335683@nixpkgs.nixlore.dev> <335683.patch.b7abe4e26b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335683#discussion_r1721073046
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
> @@ -26,29 +26,36 @@ let
> [...]
>    '';
>  
>    build-system = [
> -    python3.pkgs.poetry-core
> +    python.pkgs.poetry-core
> +  ];
> +
> +  pythonRelaxDeps = [

This used to not work right?
