From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:41:09 +0000
Message-ID: <359342.rc1858984746@nixpkgs.nixlore.dev>
In-Reply-To: <359342.r2462280336@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.r2462280336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858984746
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ninvaders/ninvaders.nix b/pkgs/games/ninvaders/ninvaders.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp nInvaders $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "nInvaders - A Space Invaders Clone based on ncurses";

See `pkgs/README.md` for guidelines on writing descriptions
```suggestion
    description = "Space Invaders clone based on ncurses";
```
