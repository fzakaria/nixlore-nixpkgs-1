From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Thu, 04 Jul 2024 10:28:36 +0000
Message-ID: <324495.rc1665503414@nixpkgs.nixlore.dev>
In-Reply-To: <324495.rc1665308579@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.rc1665308579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1665503414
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

Ok 

```
 ++ (with gst_all_1; [
    gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav
  ])
```

does the trick.
