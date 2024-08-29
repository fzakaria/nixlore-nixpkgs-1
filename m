From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.1.6 -> 24.2.1, now with 100% less Libgbm Thing(tm)
Date: Thu, 29 Aug 2024 09:40:49 +0000
Message-ID: <332413.rc1735898176@nixpkgs.nixlore.dev>
In-Reply-To: <332413.rc1704018002@nixpkgs.nixlore.dev>
References: <332413@nixpkgs.nixlore.dev> <332413.rc1704018002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332413#discussion_r1735898176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
> @@ -1,18 +1,18 @@
> -{ lib, fetchurl }:
> +{ lib, fetchFromGitLab }:
>  # When updating this package, please verify at least these build (assuming x86_64-linux):
>  # nix build .#mesa .#pkgsi686Linux.mesa .#pkgsCross.aarch64-multiplatform.mesa .#pkgsMusl.mesa
>  # Ideally also verify:
>  # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa

We're doing that in intel-media-driver and so far no one complained https://github.com/NixOS/nixpkgs/blob/4dfe798decc582285d0d4e3ec426db524ca1b10f/pkgs/development/libraries/intel-media-driver/default.nix#L59
