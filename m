From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx-rtd-dark-mode: init at 1.3.0
Date: Sat, 30 Mar 2024 15:25:40 +0000
Message-ID: <296444.rc1545436520@nixpkgs.nixlore.dev>
In-Reply-To: <296444.patch.7493cfa97499@nixpkgs.nixlore.dev>
References: <296444@nixpkgs.nixlore.dev> <296444.patch.7493cfa97499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296444#discussion_r1545436520
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix b/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, sphinx
> +, sphinx-rtd-theme
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-rtd-dark-mode";
> +  version = "1.3.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
