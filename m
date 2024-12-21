From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sat, 21 Dec 2024 17:49:38 +0000
Message-ID: <367011.rc1894663808@nixpkgs.nixlore.dev>
In-Reply-To: <367011.patch.32ff266fcb34@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.patch.32ff266fcb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894663808
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -25,29 +28,31 @@ let
> [...]
> +    rev = "10.2.1";
> +    hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
> +  };
>  in
>  buildPythonPackage rec {
>    pname = "mlx";
> -  version = "0.18.0";
> +  version = "0.21.1";

Why not using the standard commit conventions for this upgrade? Please also use the following prefix:

```
python312Packages.mlx
```

And not `python3Packages`, as that doesn't trigger builds by oforg.
