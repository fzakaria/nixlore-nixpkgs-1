From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Fri, 12 Apr 2024 07:20:26 +0000
Message-ID: <303417.rc1562135518@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561420603@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561420603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1562135518
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/linux.nix b/pkgs/by-name/bi/bitwarden-desktop/linux.nix
> @@ -0,0 +1,159 @@
> +{ lib, pname, meta, buildNpmPackage, cargo, copyDesktopItems, dbus, electron_28
> +, fetchFromGitHub, glib, gnome, gtk3, jq, libsecret, makeDesktopItem
> +, makeWrapper, moreutils, napi-rs-cli, nodejs_18, patchutils_0_4_2, pkg-config
> +, python3, runCommand, rustc, rustPlatform, ... }:

I've restructured the commits. Let me know if you want further changes. I added the `...` because we're also passing `stdenv` now, but I can change this if you prefer another solution.
