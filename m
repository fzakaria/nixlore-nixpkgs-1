From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Thu, 04 Jul 2024 11:23:06 +0000
Message-ID: <324495.rc1665566367@nixpkgs.nixlore.dev>
In-Reply-To: <324495.rc1665306046@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.rc1665306046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1665566367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
> @@ -1,34 +1,36 @@
> [...]
> +  wrapGAppsHook4,
> +  itstool,
> +  desktop-file-utils,
> +  vala,
> +  libxml2,
> +  gtk4,
> +  glib,
> +  sound-theme-freedesktop,

Signs themes are mostly dead nowadays. IIRC, the app switched to playing a built in ogg file.
