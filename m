From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-monitor-config: init at 0-unstable-2023-09-26
Date: Thu, 23 May 2024 15:56:56 +0000
Message-ID: <313993.rc1611951237@nixpkgs.nixlore.dev>
In-Reply-To: <313993.rc1611873098@nixpkgs.nixlore.dev>
References: <313993@nixpkgs.nixlore.dev> <313993.rc1611873098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313993#discussion_r1611951237
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-monitor-config/default.nix b/pkgs/desktops/gnome/misc/gnome-monitor-config/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, fetchFromGitHub, stdenv, meson, ninja, pkg-config, cairo }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-monitor-config";
> +  version = "2023-09-26";

nevermind it's here https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
