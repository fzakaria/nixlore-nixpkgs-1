From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlite-migrate: init at version 0.1a2
Date: Sat, 28 Oct 2023 04:38:37 +0000
Message-ID: <263355.rc1375164703@nixpkgs.nixlore.dev>
In-Reply-To: <263355.patch.b19edaec41ea@nixpkgs.nixlore.dev>
References: <263355@nixpkgs.nixlore.dev> <263355.patch.b19edaec41ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263355#discussion_r1375164703
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, setuptools
> +, sqlite-utils
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sqlite-migrate";
> +  version = "0.1a2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
