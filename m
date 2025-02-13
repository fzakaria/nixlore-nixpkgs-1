From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Thu, 13 Feb 2025 03:44:30 +0000
Message-ID: <373248.rc1953756957@nixpkgs.nixlore.dev>
In-Reply-To: <373248.rc1950194630@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev> <373248.rc1950194630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#discussion_r1953756957
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -5,44 +5,67 @@
> [...]
>  buildPythonPackage rec {
>    pname = "zarr";
> -  version = "2.18.3";
> -  format = "pyproject";
> +  version = "3.0.0";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

Done.
