From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311 packages for stable diffusion
Date: Fri, 19 Apr 2024 15:49:18 +0000
Message-ID: <305326.rc1572577620@nixpkgs.nixlore.dev>
In-Reply-To: <305326.patch.cf72a56839e9@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev> <305326.patch.cf72a56839e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326#discussion_r1572577620
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +pythonPackages.buildPythonPackage rec {
> +  pname = "varname";
> +  version = "0.13.0";
> +  name = "${pname}-${version}";
> +
> +  src = pythonPackages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ZOkFICn9TUloasZEOp7RgsLBSWhuQqzvaeuqOieBG+s=";

```suggestion
    hash = "sha256-ZOkFICn9TUloasZEOp7RgsLBSWhuQqzvaeuqOieBG+s=";
```
