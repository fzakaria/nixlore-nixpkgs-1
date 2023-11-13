From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyperf: 2.6.1 -> 2.6.2
Date: Mon, 13 Nov 2023 16:15:23 +0000
Message-ID: <267236.rc1391338193@nixpkgs.nixlore.dev>
In-Reply-To: <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev> <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236#discussion_r1391338193
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
> @@ -1,30 +1,26 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyperf";
> -  version = "2.6.1";
> -  format = "setuptools";
> +  version = "2.6.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Please use `pyproject = true;` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
