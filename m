From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py-slvs: init at 1.0.6
Date: Mon, 03 Jun 2024 07:31:57 +0000
Message-ID: <316751.rc1623909275@nixpkgs.nixlore.dev>
In-Reply-To: <316751.patch.c73d78095895@nixpkgs.nixlore.dev>
References: <316751@nixpkgs.nixlore.dev> <316751.patch.c73d78095895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316751#discussion_r1623909275
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  swig,
> +  cmake,
> +  ninja,
> +  setuptools,
> +  scikit-build,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
