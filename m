From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Thu, 05 Sep 2024 15:50:38 +0000
Message-ID: <332975.rc1745796583@nixpkgs.nixlore.dev>
In-Reply-To: <332975.patch.e273bc80a522@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.patch.e273bc80a522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1745796583
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chance/package.nix b/pkgs/by-name/ch/chance/package.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
> -    inherit (finalAttrs) pname version src;
> +    inherit (finalAttrs) src;

According to the PR headmatter, this is removed in order to not cause hash mismatches.
