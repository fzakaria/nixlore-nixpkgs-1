From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:38:27 +0000
Message-ID: <359342.rc1858981215@nixpkgs.nixlore.dev>
In-Reply-To: <359342.r2462280336@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.r2462280336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858981215
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ninvaders/ninvaders.nix b/pkgs/games/ninvaders/ninvaders.nix
> @@ -0,0 +1,78 @@
> [...]
> +    echo "int skill_level, level, weite;" >> nInvaders.c
> +    #echo "int ufo;" >> ufo.c
> +    echo "Ufo ufo;" >> ufo.c
> +    echo "HighScore highscore;" >> highscore.c
> +
> +    # Fix array bounds in aliens.c
> +    sed -i 's/for (k=0;k<11;k++)/for (k=0;k<10;k++)/' aliens.c
> +  '';

Just add a patch file with `patches`
