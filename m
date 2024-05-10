From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacarte: init at 3.52.0
Date: Fri, 10 May 2024 20:57:04 +0000
Message-ID: <310442.rc1597224443@nixpkgs.nixlore.dev>
In-Reply-To: <310442.patch.0939aae9b5e5@nixpkgs.nixlore.dev>
References: <310442@nixpkgs.nixlore.dev> <310442.patch.0939aae9b5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310442#discussion_r1597224443
X-GitHub-Login: Scrumplex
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

This one was renamed in #307077
