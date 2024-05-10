From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacarte: init at 3.52.0
Date: Fri, 10 May 2024 21:50:54 +0000
Message-ID: <310442.rc1597256580@nixpkgs.nixlore.dev>
In-Reply-To: <310442.rc1597224443@nixpkgs.nixlore.dev>
References: <310442@nixpkgs.nixlore.dev> <310442.rc1597224443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310442#discussion_r1597256580
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacarte/package.nix b/pkgs/by-name/al/alacarte/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  python3,
> +  autoconf,
> +  automake,
> +  gettext,
> +  pkg-config,
> +  libxslt,
> +  gobject-introspection,
> +  wrapGAppsHook,

Yeah I was also wondering why there's `wrapGAppsHook4` and no `wrapGAppsHook3` for GTK3. Glad to know it was renamed
