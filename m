From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Add libsecret for bitwarden
Date: Mon, 23 Sep 2024 03:50:20 +0000
Message-ID: <343845.rc1770747169@nixpkgs.nixlore.dev>
In-Reply-To: <343845.rc1770741591@nixpkgs.nixlore.dev>
References: <343845@nixpkgs.nixlore.dev> <343845.rc1770741591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343845#discussion_r1770747169
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -205,6 +205,8 @@ rec {
>        at-spi2-core
>        pciutils # for FreeCAD
>        pipewire # immersed-vr wayland support
> +
> +      libsecret

What's wrong with the commit message and pr title?
