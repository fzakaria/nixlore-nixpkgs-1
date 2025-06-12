From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 19:30:52 +0000
Message-ID: <410209.rc2143488674@nixpkgs.nixlore.dev>
In-Reply-To: <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev> <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#discussion_r2143488674
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -1,94 +1,164 @@
> [...]
> +    owner = "fmtlib";
> +    repo = "fmt";
> +    rev = "10.2.1";
> +    hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
>    };
> +in
> +let
> +  mlx = buildPythonPackage rec {

```suggestion
  mlx = buildPythonPackage rec {
```
