From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyocr: 0.8.3->0.8.5
Date: Sat, 28 Oct 2023 04:30:53 +0000
Message-ID: <263437.rc1375163915@nixpkgs.nixlore.dev>
In-Reply-To: <263437.patch.a2abc8e2e898@nixpkgs.nixlore.dev>
References: <263437@nixpkgs.nixlore.dev> <263437.patch.a2abc8e2e898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263437#discussion_r1375163915
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyocr/default.nix b/pkgs/development/python-modules/pyocr/default.nix
> @@ -7,12 +7,15 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyocr";
> -  version = "0.8.3";
> +  version = "0.8.5";
>    disabled = !isPy3k;
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
FYI: We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
