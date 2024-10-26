From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: add xdg-user-dirs for flutter apps
Date: Sat, 26 Oct 2024 10:45:39 +0000
Message-ID: <350962.rc1817772207@nixpkgs.nixlore.dev>
In-Reply-To: <350962.rc1815740209@nixpkgs.nixlore.dev>
References: <350962@nixpkgs.nixlore.dev> <350962.rc1815740209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350962#discussion_r1817772207
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -205,6 +205,7 @@ rec {
>        at-spi2-core
>        pciutils # for FreeCAD
>        pipewire # immersed-vr wayland support
> +      xdg-user-dirs # flutter desktop apps

I don't know, but I'm sure somebody who knows more about appimage than me will — I just noticed the comment and thought it looked like it was in the wrong place :)
