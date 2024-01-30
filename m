From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Tue, 30 Jan 2024 11:54:51 +0000
Message-ID: <280874.rc1471079875@nixpkgs.nixlore.dev>
In-Reply-To: <280874.rc1470676474@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev> <280874.rc1470676474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#discussion_r1471079875
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenvNoCC, fetchFromGitLab, gtk3 }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "antu-icon-theme";
> +  version = "ff16444b";

I believe guidelines were updated recently, and unstable without previous version tags should be prefixed with `0-` (i.e. `0-unstable-YYYY-MM-DD`): https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
