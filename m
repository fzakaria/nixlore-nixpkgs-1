From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastjet: re-init at 3.4.2.1
Date: Wed, 08 Jan 2025 22:42:06 +0000
Message-ID: <370858.rc1907944427@nixpkgs.nixlore.dev>
In-Reply-To: <370858.rc1907934991@nixpkgs.nixlore.dev>
References: <370858@nixpkgs.nixlore.dev> <370858.rc1907934991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370858#discussion_r1907944427
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastjet/default.nix b/pkgs/development/python-modules/fastjet/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    pname = "fastjet";
> +    inherit version;
> +    hash = "sha256-YlYJWCdwEBiG+koh1X2app1HinvktryisxP/C024g1k=";
> +  };
> +

> to not have to deal with submodules.

Makes sense indeed, thanks for clarifying.
