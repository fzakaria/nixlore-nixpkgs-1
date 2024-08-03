From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.nutils: unbreak by adding missing deps; python312Packages.nutils-poly: init
Date: Sat, 03 Aug 2024 16:07:43 +0000
Message-ID: <331845.rc1702813404@nixpkgs.nixlore.dev>
In-Reply-To: <331845.rc1702796401@nixpkgs.nixlore.dev>
References: <331845@nixpkgs.nixlore.dev> <331845.rc1702796401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331845#discussion_r1702813404
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nutils-poly/default.nix b/pkgs/development/python-modules/nutils-poly/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  pythonImportsCheck = [ "nutils_poly" ];
> +
> +  meta = {
> +    description = "Low-level functions for evaluating and manipulating polynomials";
> +    homepage = "https://github.com/nutils/poly-py";
> +    license = lib.licenses.mit;

Both
https://github.com/nutils/poly-py/blob/main/Cargo.toml
and
https://pypi.org/project/nutils-poly/
list the package as MIT.

Should I still ask that they add a `LICENSE` file to the repo?
