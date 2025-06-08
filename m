From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Sun, 08 Jun 2025 05:34:36 +0000
Message-ID: <405037.rc2134426014@nixpkgs.nixlore.dev>
In-Reply-To: <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2134426014
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +let
> +  typedload = buildPythonPackage rec {
> +    pname = "typedload";
> +    version = "2.37";
> +    format = "pyproject";
> +
> +    src = fetchPypi {

Recently a call has been made to prefer fetching python modules from source if possible. Can you look into this?
