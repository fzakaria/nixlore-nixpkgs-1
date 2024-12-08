From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Sun, 08 Dec 2024 14:15:03 +0000
Message-ID: <363130.rc1874839127@nixpkgs.nixlore.dev>
In-Reply-To: <363130.patch.1802b4b4e51c@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.patch.1802b4b4e51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1874839127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -27,20 +26,20 @@ let
> [...]
>  buildPythonPackage rec {
>    pname = "jax";
> -  version = "0.4.28";
> +  version = "0.4.36";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> +  disabled = pythonOlder "3.10";

Same, I would get rid of that.
