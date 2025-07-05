From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyhdfe,linearmodels}: init at {0.2.0,6.1}
Date: Sat, 05 Jul 2025 02:58:22 +0000
Message-ID: <421758.rc2186463602@nixpkgs.nixlore.dev>
In-Reply-To: <421758.patch.35688eeb4312@nixpkgs.nixlore.dev>
References: <421758@nixpkgs.nixlore.dev> <421758.patch.35688eeb4312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421758#discussion_r2186463602
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhdfe/default.nix b/pkgs/development/python-modules/pyhdfe/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pyhdfe" ];
> +
> +  meta = {
> +    description = "PyHDFE is a Python 3 implementation of algorithms for absorbing high dimensional fixed effects.";

```suggestion
    description = "Python 3 implementation of algorithms for absorbing high dimensional fixed effects";
```
