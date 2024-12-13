From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 16:28:07 +0000
Message-ID: <364692.rc1884184095@nixpkgs.nixlore.dev>
In-Reply-To: <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884184095
X-GitHub-Login: maevii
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

Why isn't the binary's name just `touche`? This makes it quite annoying to launch, especially since it has no `desktopItem` (which you should also consider adding, if possible).
