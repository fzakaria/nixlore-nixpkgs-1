From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Thu, 27 Jun 2024 13:34:38 +0000
Message-ID: <318552.rc1657152997@nixpkgs.nixlore.dev>
In-Reply-To: <318552.rc1657026524@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.rc1657026524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1657152997
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/package.nix b/pkgs/by-name/do/doomsday-engine/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  assimp,
> +  qt5,
> +  xorg,
> +}:
> +let
> +  version = "2.3.1";
> +in
> +callPackage (import ./generic.nix {

This was a suggestion made by @getchoo — clearly a consensus has to be made on what should be the right pattern to have here. I went with the solution you proposed here initially but they said their way looked cleaner 🤷🏼‍♀️
