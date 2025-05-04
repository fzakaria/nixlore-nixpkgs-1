From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Sun, 04 May 2025 20:02:36 +0000
Message-ID: <402741.rc2072699357@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#discussion_r2072699357
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -49,6 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
>    ];
>  
> +  cargoBuildFlags = [ "--features=autostart" ];
> +

```suggestion
  buildFeatures = [ "autostart" ];

```
