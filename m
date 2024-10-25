From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: add xdg-user-dirs for flutter apps
Date: Fri, 25 Oct 2024 15:08:25 +0000
Message-ID: <350962.rc1816874641@nixpkgs.nixlore.dev>
In-Reply-To: <350962.rc1815740209@nixpkgs.nixlore.dev>
References: <350962@nixpkgs.nixlore.dev> <350962.rc1815740209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350962#discussion_r1816874641
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -205,6 +205,7 @@ rec {
>        at-spi2-core
>        pciutils # for FreeCAD
>        pipewire # immersed-vr wayland support
> +      xdg-user-dirs # flutter desktop apps

Thanks and sorry. I seem to have somehow overlooked the _libraries_ in the comment happily reading "but nevertheless expected by at least one appimage" part.
Moving to `targetPkgs`.
Or should I drop the PR?
