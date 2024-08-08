From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.llm: 0.14 -> 0.15, python311Packages.sqlite-utils: 3.36 -> 3.37
Date: Thu, 08 Aug 2024 16:07:23 +0000
Message-ID: <333251.rc1709842234@nixpkgs.nixlore.dev>
In-Reply-To: <333251.patch.a33ef7243a49@nixpkgs.nixlore.dev>
References: <333251@nixpkgs.nixlore.dev> <333251.patch.a33ef7243a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333251#discussion_r1709842234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
> @@ -14,17 +14,17 @@
> [...]
>    sqlite-utils,
>  }:
> -
>  buildPythonPackage rec {
>    pname = "sqlite-utils";
> -  version = "3.36";
> +  version = "3.37";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `build-system = [ setuptools ]`
