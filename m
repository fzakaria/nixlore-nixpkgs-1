From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyinstaller: init at 6.8.0, with dependencies
Date: Thu, 04 Jul 2024 11:26:53 +0000
Message-ID: <319604.rc1665570617@nixpkgs.nixlore.dev>
In-Reply-To: <319604.patch.3007cb419361@nixpkgs.nixlore.dev>
References: <319604@nixpkgs.nixlore.dev> <319604.patch.3007cb419361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319604#discussion_r1665570617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyinstaller-hooks-contrib";
> +  version = "2024.7";
> +
> +  format = "setuptools";

```suggestion
    pyproject = true;
```
