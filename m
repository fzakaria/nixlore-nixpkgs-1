From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 11:39:59 +0000
Message-ID: <372053.rc1907051281@nixpkgs.nixlore.dev>
In-Reply-To: <372053.rc1906692853@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev> <372053.rc1906692853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053#discussion_r1907051281
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -112,6 +120,51 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  passthru =
> +    let
> +      packages = callPackage ./passthru-packages.nix { inherit appName; };

@GaetanLepage Maybe we need add both `vanillatdPackages` and `vanillaraPackages` for **Tiberian Dawn** and **Red Alert**. Because `vanillara.vanillatdPackages.demo` looks strange
