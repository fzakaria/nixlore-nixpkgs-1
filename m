From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: fix and enable strictDeps build
Date: Fri, 30 May 2025 21:58:36 +0000
Message-ID: <412489.rc2116714900@nixpkgs.nixlore.dev>
In-Reply-To: <412489.patch.66496d64caba@nixpkgs.nixlore.dev>
References: <412489@nixpkgs.nixlore.dev> <412489.patch.66496d64caba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412489#discussion_r2116714900
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
> @@ -70,17 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    perl
> +    pkg-config
>      tcl
> +    w3m
>      which
>      zlib
> -    w3m
> -    pkg-config

I just sorted the build list here, the only actual additions were perl and libkrb5
