From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Tue, 17 Dec 2024 13:07:57 +0000
Message-ID: <364692.rc1888492387@nixpkgs.nixlore.dev>
In-Reply-To: <364692.rc1884184095@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.rc1884184095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1888492387
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  python3,
> +  wrapGAppsHook4,
> +
> +  libadwaita,
> +  xorg,
> +}:
> +let
> +  fqpn = "com.github.joseexposito.touche";

It seems that the AUR package exports it as `touche`: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=touche#n56. That's good enough for me
