From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.svcs: init at 25.1.0
Date: Wed, 26 Mar 2025 21:26:09 +0000
Message-ID: <393328.rc2015020868@nixpkgs.nixlore.dev>
In-Reply-To: <393328.patch.9a704957c4eb@nixpkgs.nixlore.dev>
References: <393328@nixpkgs.nixlore.dev> <393328.patch.9a704957c4eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393328#discussion_r2015020868
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "svcs";
> +  version = "25.1.0";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.9";

may not be necessary? not sure.
