From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Mon, 12 Feb 2024 16:21:59 +0000
Message-ID: <285561.rc1486440125@nixpkgs.nixlore.dev>
In-Reply-To: <285561@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1486440125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-plugins/default.nix b/pkgs/development/python-modules/mkdocs-plugins/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  mkdocs,
> +  pytestCheckHook,
> +  pythonImportsCheckHook,
> +  rich,
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "mkdocs-plugins";

```suggestion
  pname = "neoteroi-mkdocs";
```
https://pypi.org/project/mkdocs-plugins/ doesn't exist
