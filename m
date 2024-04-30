From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopandas: 0.14.3 -> 0.14.4
Date: Tue, 30 Apr 2024 16:09:14 +0000
Message-ID: <307743.rc1585128974@nixpkgs.nixlore.dev>
In-Reply-To: <307743.patch.dd03cbc938f9@nixpkgs.nixlore.dev>
References: <307743@nixpkgs.nixlore.dev> <307743.patch.dd03cbc938f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307743#discussion_r1585128974
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "geopandas";
> -  version = "0.14.3";
> +  version = "0.14.4";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please use a new parameter, `pyproject` instead to prevent legacy build?
Also, we need to add `setuptools` to `build-system`. Thanks.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
