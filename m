From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardimpose: init at 0.2.1
Date: Tue, 10 Dec 2024 04:32:27 +0000
Message-ID: <363750.rc1877289401@nixpkgs.nixlore.dev>
In-Reply-To: <363750.patch.247078a22e2c@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev> <363750.patch.247078a22e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750#discussion_r1877289401
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +  setuptools,
> +  pymupdf,
> +}:
> +buildPythonPackage rec {
> +  pname = "cardimpose";
> +  version = "0.2.1";
> +  pyproject = true;

```suggestion
  pyproject = false;
```
Nitpick: While this does work, *technically* the project doesn't support PEP517/have a pyproject.toml
