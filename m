From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-material-gtk-theme: init at 0-unstable-2024-08-09
Date: Sat, 07 Dec 2024 14:36:49 +0000
Message-ID: <362216.rc1874497793@nixpkgs.nixlore.dev>
In-Reply-To: <362216.rc1874414584@nixpkgs.nixlore.dev>
References: <362216@nixpkgs.nixlore.dev> <362216.rc1874414584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362216#discussion_r1874497793
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +}:
> +let
> +  pname = "gruvbox-material-gtk-theme";
> +  version = "0-unstable-2024-08-09";
> +in
> +stdenvNoCC.mkDerivation {
> +  inherit pname version;

resolved!
