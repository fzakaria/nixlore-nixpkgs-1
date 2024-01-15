From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.agate: 1.7.1 -> 1.9.1
Date: Mon, 15 Jan 2024 08:22:00 +0000
Message-ID: <280993.rc1452048352@nixpkgs.nixlore.dev>
In-Reply-To: <280993.patch.4ea89c0114cf@nixpkgs.nixlore.dev>
References: <280993@nixpkgs.nixlore.dev> <280993.patch.4ea89c0114cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280993#discussion_r1452048352
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "agate";
> -  version = "1.7.1";
> +  version = "1.9.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
The next time you see `format = setuptools`, please change it to `pyproject = true` to avoid legacy build.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
