From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Sat, 06 Jul 2024 04:23:28 +0000
Message-ID: <324495.rc1667252234@nixpkgs.nixlore.dev>
In-Reply-To: <324495.rc1665308579@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.rc1665308579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1667252234
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
> @@ -52,6 +54,7 @@ stdenv.mkDerivation rec {
>      gnome-desktop
>      geocode-glib_2
>      geoclue2
> +    gst_all_1.gstreamer

Looks like some are still needed, if I just leave the base plugins and gstreamer sound does not play, but does not crashes.
![image](https://github.com/NixOS/nixpkgs/assets/50095635/b3f9a4d8-f17d-4bb6-afa6-1d4455858141)
