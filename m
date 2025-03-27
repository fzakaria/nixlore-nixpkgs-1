From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.svcs: init at 25.1.0
Date: Thu, 27 Mar 2025 08:06:11 +0000
Message-ID: <393328.rc2015879549@nixpkgs.nixlore.dev>
In-Reply-To: <393328.rc2015020868@nixpkgs.nixlore.dev>
References: <393328@nixpkgs.nixlore.dev> <393328.rc2015020868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393328#discussion_r2015879549
X-GitHub-Login: taranarmo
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

You're right, thanks
