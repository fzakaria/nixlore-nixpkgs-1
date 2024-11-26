From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:35:55 +0000
Message-ID: <359342.rc1858978142@nixpkgs.nixlore.dev>
In-Reply-To: <359342.r2462280336@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.r2462280336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858978142
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ninvaders/default.nix b/pkgs/games/ninvaders/default.nix
> @@ -0,0 +1,4 @@
> +{
> +  pkgs ? import <nixpkgs> { },
> +}:
> +pkgs.callPackage ./ninvaders.nix { }

We don't need this — the main `pkgs/games/ninvaders/ninvaders.nix` should be moved to `pkgs/by-name/ni/ninvaders/package.nix` per the new by-name system (see pkgs/by-name/README.md)
