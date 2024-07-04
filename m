From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Thu, 04 Jul 2024 10:56:39 +0000
Message-ID: <324495.rc1665536206@nixpkgs.nixlore.dev>
In-Reply-To: <324495.rc1665306046@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.rc1665306046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1665536206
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

I don't see any sound themes in `/nix/store/mcvwh9a7mgk2ld7ica4kdbf8qs54r527-gnome-clocks-46.0`.

But I suppose it should be fine to remove this since I can see these in 

![image](https://github.com/NixOS/nixpkgs/assets/50095635/94d6d929-eba7-4b51-be56-f128e8c87110)
Does NixOS by default links sound themes in `/run` or is it controlled by some option?
