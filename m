From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libcst: 1.7.0 -> 1.8.0
Date: Mon, 02 Jun 2025 19:43:28 +0000
Message-ID: <411796.rc2122012902@nixpkgs.nixlore.dev>
In-Reply-To: <411796.patch.bdcf7778484e@nixpkgs.nixlore.dev>
References: <411796@nixpkgs.nixlore.dev> <411796.patch.bdcf7778484e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411796#discussion_r2122012902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml-ft/default.nix b/pkgs/development/python-modules/pyyaml-ft/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  libyaml,
> +  pytestCheckHook,
> +  pythonOlder,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyyaml";

Oops
```suggestion
  pname = "pyyaml-ft";
```
https://github.com/NixOS/nixpkgs/pull/413344
