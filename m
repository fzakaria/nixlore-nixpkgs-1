From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Sun, 23 Mar 2025 18:05:33 +0000
Message-ID: <274836.rc2009187941@nixpkgs.nixlore.dev>
In-Reply-To: <274836.patch.491d1a58ad0d@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev> <274836.patch.491d1a58ad0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#discussion_r2009187941
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL1/package.nix b/pkgs/by-name/sd/SDL1/package.nix
> @@ -143,13 +133,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        SDL_mixer
> +        SDL_net
> +        SDL_sound
> +        SDL_ttf
> +        sfxr
> +        vlc
> +        ;
> +    };

this passthru test list isn't very meaningful since #389106 was merged. I am not even sure this is a good idea to have at all, hydra and nixpkgs-review should catch builds of any dependents.
