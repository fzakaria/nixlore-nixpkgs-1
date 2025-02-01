From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pint-xarray: init at 0.4
Date: Sat, 01 Feb 2025 20:09:59 +0000
Message-ID: <377344.rc1938337459@nixpkgs.nixlore.dev>
In-Reply-To: <377344.patch.a8e98ca375df@nixpkgs.nixlore.dev>
References: <377344@nixpkgs.nixlore.dev> <377344.patch.a8e98ca375df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377344#discussion_r1938337459
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pint-xarray/default.nix b/pkgs/development/python-modules/pint-xarray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "pint_xarray"
> +  ];
> +
> +  meta = {
> +    description = "Interface for using pint with xarray, providing convenience accessors";
> +    homepage = "https://github.com/xarray-contrib/pint-xarray";

add changelog please
