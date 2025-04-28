From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: init at 1.22.1
Date: Mon, 28 Apr 2025 15:14:18 +0000
Message-ID: <402203.rc2063891787@nixpkgs.nixlore.dev>
In-Reply-To: <402203.rc2063058052@nixpkgs.nixlore.dev>
References: <402203@nixpkgs.nixlore.dev> <402203.rc2063058052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402203#discussion_r2063891787
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -0,0 +1,136 @@
> +{
> +  lib,
> +  stdenv,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeWrapper,

Can we use `makeBinaryWrapper` even if using dynamic config such as depend of `NIXOS_OZONE_WL`?

https://github.com/NixOS/nixpkgs/blob/48958d802b911408c6432d6aba9fd13c149bf137/pkgs/applications/misc/1password-gui/linux.nix#L139-L155

https://github.com/NixOS/nixpkgs/issues/172583
