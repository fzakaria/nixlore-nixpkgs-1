From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.eigenpy: 3.6.0 -> 3.7.0, build with buildPythonPackage
Date: Mon, 24 Jun 2024 09:49:02 +0000
Message-ID: <320945.rc1650717034@nixpkgs.nixlore.dev>
In-Reply-To: <320945.patch.f73d45664734@nixpkgs.nixlore.dev>
References: <320945@nixpkgs.nixlore.dev> <320945.patch.f73d45664734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320945#discussion_r1650717034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
> @@ -11,15 +11,16 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +buildPythonPackage rec {
>    pname = "eigenpy";
> -  version = "3.6.0";
> +  version = "3.7.0";
> +  pyproject = false; # Built with cmake

```suggestion
  format = "other";
```
