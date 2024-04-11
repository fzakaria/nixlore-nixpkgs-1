From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 18:07:26 +0000
Message-ID: <303417.rc1561426554@nixpkgs.nixlore.dev>
In-Reply-To: <303417.patch.3d477f120d50@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.patch.3d477f120d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561426554
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/linux.nix b/pkgs/by-name/bi/bitwarden-desktop/linux.nix
> @@ -0,0 +1,159 @@
> [...]
> +, python3, runCommand, rustc, rustPlatform, ... }:
> +
> +let
> +  icon = "bitwarden";
> +  electron = electron_28;
> +in buildNpmPackage rec {
> +  inherit pname meta;
> +  version = "2024.3.0";

The versions between Linux and Darwin are set independently at the moment.
