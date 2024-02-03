From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gudhi: 3.8.0 -> 3.9.0
Date: Sat, 03 Feb 2024 18:39:52 +0000
Message-ID: <279401.rc1477111268@nixpkgs.nixlore.dev>
In-Reply-To: <279401.patch.931f4506366c@nixpkgs.nixlore.dev>
References: <279401@nixpkgs.nixlore.dev> <279401.patch.931f4506366c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279401#discussion_r1477111268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
> @@ -19,20 +20,18 @@
>  
>  buildPythonPackage rec {
>    pname = "gudhi";
> -  version = "3.8.0";
> -  format = "setuptools";
> +  version = "3.9.0";
> +  format = "pyproject";

afaicr we now use
```suggestion
  pyproject = true;
```
