From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sun, 29 Dec 2024 17:06:07 +0000
Message-ID: <369113.rc1899165092@nixpkgs.nixlore.dev>
In-Reply-To: <369113.patch.c81e338769c8@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev> <369113.patch.c81e338769c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#discussion_r1899165092
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,166 @@
> [...]
> +        hicolor-icon-theme
> +        playerctl
> +        pop-icon-theme
> +        pop-launcher
> +        xdg-user-dirs
> +      ]
> +      ++ lib.optionals cfg.unstable.protocols.enable [
> +        cosmic-protocols

This does not do anything useful as far as I know...?
