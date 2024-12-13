From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 20:51:25 +0000
Message-ID: <364692.rc1884529412@nixpkgs.nixlore.dev>
In-Reply-To: <364692.rc1884184095@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.rc1884184095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884529412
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

I have no idea, and upstream is apparently this way by default. A symlink won't hurt though
