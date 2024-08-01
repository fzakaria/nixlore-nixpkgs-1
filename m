From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sphinx immaterial theme at version 0.11.11
Date: Thu, 01 Aug 2024 14:13:23 +0000
Message-ID: <319350.rc1700279763@nixpkgs.nixlore.dev>
In-Reply-To: <319350.r2212974825@nixpkgs.nixlore.dev>
References: <319350@nixpkgs.nixlore.dev> <319350.r2212974825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319350#discussion_r1700279763
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, pydantic-extra-types
> +, appdirs
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-immaterial";
> +  version = "0.11.11";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
