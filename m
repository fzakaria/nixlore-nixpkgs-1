From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: fix failing build
Date: Sat, 28 Oct 2023 04:01:18 +0000
Message-ID: <263548.rc1375160454@nixpkgs.nixlore.dev>
In-Reply-To: <263548.patch.92ad36561736@nixpkgs.nixlore.dev>
References: <263548@nixpkgs.nixlore.dev> <263548.patch.92ad36561736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263548#discussion_r1375160454
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -17,18 +19,18 @@
>  buildPythonPackage rec {
>    pname = "pywebview";
>    version = "4.3.3";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
