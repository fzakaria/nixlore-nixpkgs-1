From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: 0.7.0 -> 0.8.0
Date: Mon, 29 Jul 2024 16:55:14 +0000
Message-ID: <330868.rc1695557077@nixpkgs.nixlore.dev>
In-Reply-To: <330868.rc1695351301@nixpkgs.nixlore.dev>
References: <330868@nixpkgs.nixlore.dev> <330868.rc1695351301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330868#discussion_r1695557077
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -2,46 +2,42 @@
> [...]
>    ];
>  
> -  cargoHash = "sha256-w1uXCH8Ybf78EPTIKrhPlPHAnNBp1iiBpFJHY98IPWY=";
> +  cargoHash = "sha256-2aHJnGSuP0TEBMxF1zljbEyk1g6ECTpnByyH8jaj78s=";
>  
> -  # Crashes at runtime on darwin with:
> -  # Library not loaded: .../out/lib/libsixel.1.dylib
> -  buildFeatures = lib.optionals (!stdenv.isDarwin) [ "sixel" ];

@GaetanLepage works on `aarch64-darwin` in WezTerm, no crashes 
![image](https://github.com/user-attachments/assets/587ae150-61e2-40f3-8b87-e70ada2bd2d1)
