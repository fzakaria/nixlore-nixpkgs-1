From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] libretro: refactor infrastructure
Date: Wed, 20 Nov 2024 21:29:01 +0000
Message-ID: <357228.rc1851003990@nixpkgs.nixlore.dev>
In-Reply-To: <357228.rc1850953831@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev> <357228.rc1850953831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228#discussion_r1851003990
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/easyrpg.nix b/pkgs/applications/emulators/libretro/cores/easyrpg.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pcre
> +    pixman
> +    speexdsp
> +  ];
> +  patches = [
> +    # The following patch is shared with easyrpg-player.
> +    # Update when new versions of liblcf and easyrpg-player are released.
> +    # See pkgs/games/easyrpg-player/default.nix for details.

Done.
