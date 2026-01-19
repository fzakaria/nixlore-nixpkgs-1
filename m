From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blheli-cohfigurator: init at 1.2.0
Date: Mon, 19 Jan 2026 06:19:32 +0000
Message-ID: <310820.rc2703364718@nixpkgs.nixlore.dev>
In-Reply-To: <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
References: <310820@nixpkgs.nixlore.dev> <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310820#discussion_r2703364718
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blheli-configurator/package.nix b/pkgs/by-name/bl/blheli-configurator/package.nix
> @@ -0,0 +1,60 @@
> +{ lib, stdenv, fetchurl, unzip, makeDesktopItem, copyDesktopItems, nwjs084, wrapGAppsHook3, gsettings-desktop-schemas, gtk3 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blheli-configurator";
> +  version = "1.2.0";
> +  src = fetchurl {

Any reason to not `fetchFromGitHub` the actual source in git?
