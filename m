From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 13:04:51 +0000
Message-ID: <372053.rc1907153058@nixpkgs.nixlore.dev>
In-Reply-To: <372053.rc1906692853@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev> <372053.rc1906692853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053#discussion_r1907153058
X-GitHub-Login: JohnRTitor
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

Let's keep it how it is, I thought the plugins were uniform, so we could get away with one of vanillatdPackages and vanillaraPackages.
