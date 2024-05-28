From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Tue, 28 May 2024 14:26:00 +0000
Message-ID: <313761.rc1617344440@nixpkgs.nixlore.dev>
In-Reply-To: <313761.rc1613090179@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.rc1613090179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1617344440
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
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/archive/refs/heads/master.tar.gz";

Revised in new commit-- I changed the base function to fetchFromGitHub and updated the SHA256 hash as a result.
