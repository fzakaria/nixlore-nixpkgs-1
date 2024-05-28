From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Tue, 28 May 2024 14:24:43 +0000
Message-ID: <313761.rc1617342127@nixpkgs.nixlore.dev>
In-Reply-To: <313761.rc1613086779@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.rc1613086779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1617342127
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Everforest-GTK-Theme";

This should now be resolved in a new commit-- I changed the repo name to the version intercaps to reflect the github repo name.
