From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Mon, 01 Apr 2024 15:40:18 +0000
Message-ID: <300104.rc1546461845@nixpkgs.nixlore.dev>
In-Reply-To: <300104.rc1546409775@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.rc1546409775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1546461845
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pandoc
> +    ninja
> +    glib
> +    pkg-config
> +    dbus
> +    appstream
> +    gtk4
> +    wrapGAppsHook

I think it is wrapGAppsHook4
