From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.radian: 0.6.12 -> 0.6.13
Date: Fri, 13 Sep 2024 03:19:42 +0000
Message-ID: <341405.rc1758117142@nixpkgs.nixlore.dev>
In-Reply-To: <341405.patch.d5b29d1ea167@nixpkgs.nixlore.dev>
References: <341405@nixpkgs.nixlore.dev> <341405.patch.d5b29d1ea167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341405#discussion_r1758117142
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "radian";
> -  version = "0.6.12";
> +  version = "0.6.13";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `build-system = [ setuptools ];` to avoid the legacy build.

see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
