From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Wed, 07 Feb 2024 07:18:08 +0000
Message-ID: <286522.rc1480991898@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478639764@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478639764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480991898
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,263 @@
> [...]
> +        qqc2-breeze-style
> +        qqc2-desktop-style
> +
> +        # misc Plasma extras
> +        kdeplasma-addons
> +
> +        pkgs.xdg-user-dirs # recommended upstream
> +        xdg-desktop-portal-kde # FIXME: figure out how to install this properly

Seems to be fine now.
