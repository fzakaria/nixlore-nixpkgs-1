From: "jakub-pravda" <jakub-pravda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-launcher: init at 9.9.10132
Date: Mon, 16 Dec 2024 19:35:39 +0000
Message-ID: <365034.rc1887429866@nixpkgs.nixlore.dev>
In-Reply-To: <365034.rc1884648646@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev> <365034.rc1884648646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034#discussion_r1887429866
X-GitHub-Login: jakub-pravda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-pc/package.nix b/pkgs/by-name/sh/shadow-pc/package.nix
> @@ -0,0 +1,43 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "shadow-launcher";
> +  version = "9.9.10132";
> +  src = fetchurl {
> +    url = "https://update.shadow.tech/launcher/prod/linux/ubuntu_18.04/ShadowPC.AppImage";

Changed to use url with defined version
