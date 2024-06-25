From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 25 Jun 2024 23:51:15 +0000
Message-ID: <318552.rc1653751527@nixpkgs.nixlore.dev>
In-Reply-To: <318552.rc1652662011@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.rc1652662011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1653751527
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/generic.nix b/pkgs/by-name/do/doomsday-engine/generic.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Doom / Heretic / Hexen port with enhanced graphics";
> +    homepage = "https://dengine.net/";
> +    license = with lib.licenses; [
> +      gpl3 # Applications
> +      lgpl3 # Core libraries
> +    ];
> +    maintainers = with lib.maintainers; [ pluiedev ];

It's `doomsday`, actually :p
