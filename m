From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xarray: 2023.11.0 -> 2024.1.1
Date: Mon, 05 Feb 2024 03:29:27 +0000
Message-ID: <286359.rc1477631655@nixpkgs.nixlore.dev>
In-Reply-To: <286359.rc1477572926@nixpkgs.nixlore.dev>
References: <286359@nixpkgs.nixlore.dev> <286359.rc1477572926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286359#discussion_r1477631655
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
> @@ -13,14 +13,14 @@
> [...]
>  buildPythonPackage rec {
>    pname = "xarray";
> -  version = "2023.11.0";
> -  format = "pyproject";
> +  version = "2024.1.1";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";

Done.
