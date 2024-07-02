From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Tue, 02 Jul 2024 14:21:36 +0000
Message-ID: <314116.rc1662629509@nixpkgs.nixlore.dev>
In-Reply-To: <314116.rc1661602689@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.rc1661602689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1662629509
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +, lib
> +, bash
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  name = "Steam-Play-None";
> +  version = "0-unstable-2022-12-15";
> +  src = fetchFromGitHub {
> +    repo = finalAttrs.name;

It seems it's not case sensitive anyway, so we'll keep finalAttrs.
