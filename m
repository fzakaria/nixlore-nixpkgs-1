From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linode-cli: 5.26.1 -> 5.45.0
Date: Sat, 28 Oct 2023 05:57:02 +0000
Message-ID: <263074.rc1375179222@nixpkgs.nixlore.dev>
In-Reply-To: <263074.patch.10add799d894@nixpkgs.nixlore.dev>
References: <263074@nixpkgs.nixlore.dev> <263074.patch.10add799d894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263074#discussion_r1375179222
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi3/default.nix b/pkgs/development/python-modules/openapi3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, requests
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "openapi3";
> +  version = "1.8.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
