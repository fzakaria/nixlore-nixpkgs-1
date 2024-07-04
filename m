From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Thu, 04 Jul 2024 11:02:12 +0000
Message-ID: <324495.rc1665543146@nixpkgs.nixlore.dev>
In-Reply-To: <324495.rc1665306046@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.rc1665306046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1665543146
X-GitHub-Login: JohnRTitor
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

Looks like there is [`xdg.sounds.enable`](https://search.nixos.org/options?channel=unstable&show=xdg.sounds.enable&from=0&size=50&sort=relevance&type=packages&query=sound), enabled by default. So let's remove this?
