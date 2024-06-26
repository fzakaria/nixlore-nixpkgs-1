From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 26 Jun 2024 18:51:08 +0000
Message-ID: <318552.rc1655372507@nixpkgs.nixlore.dev>
In-Reply-To: <318552.rc1652662611@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.rc1652662611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1655372507
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/generic.nix b/pkgs/by-name/do/doomsday-engine/generic.nix
> @@ -0,0 +1,49 @@
> [...]
> +  SDL2,
> +  SDL2_mixer,
> +  the-foundation,
> +  ncurses,
> +}:
> +stdenv.mkDerivation (drvArgs // {
> +  nativeBuildInputs = [
> +    cmake

Ninja took 140 seconds and Make took 147 seconds with my experiments, which is not really a significant improvement IMO
