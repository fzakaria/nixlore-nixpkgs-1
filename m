From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sat, 15 Jun 2024 05:05:25 +0000
Message-ID: <319969.rc1640759945@nixpkgs.nixlore.dev>
In-Reply-To: <319969.patch.d7aecd3cb007@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev> <319969.patch.d7aecd3cb007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#discussion_r1640759945
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -36,21 +36,20 @@ let
> [...]
> +        excludes = [ ];
> +        hash = "sha256-6LOTgbOCfETNTmshyXgtDZf9y4t/2iqRuVPkz9dYPHc=";
>        })
> -      ./no-deny-warnings.patch
>      ];
>      sourceRoot = "${src.name}/libflux";
> -    cargoSha256 = "sha256-MoI5nxLGA/3pduZ+vgmSG3lm3Nx58SP+6WXQl2pX9Lc=";
> +    cargoSha256 = "sha256-O+t4f4P5291BuyARH6Xf3LejMFEQEBv+qKtyjHRhclA=";

nit
```suggestion
    cargoHash = "sha256-O+t4f4P5291BuyARH6Xf3LejMFEQEBv+qKtyjHRhclA=";
```
