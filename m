From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-remote-desktop: re-enable tests
Date: Thu, 04 Jul 2024 11:33:00 +0000
Message-ID: <324361.rc1665577257@nixpkgs.nixlore.dev>
In-Reply-To: <324361.rc1664475226@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev> <324361.rc1664475226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361#discussion_r1665577257
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
> @@ -20,12 +20,18 @@
>  , libopus
>  , libxkbcommon
>  , gdk-pixbuf
> +, cmake

It must've been included (or superseded) by another dependency, because the build used to fail because it was missing when I removed `"-Dtests=false"`. Removing…
