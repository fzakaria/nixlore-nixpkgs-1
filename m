From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak-builder: 1.2.3 -> 1.4.2
Date: Sat, 02 Mar 2024 18:09:08 +0000
Message-ID: <280152.rc1510014706@nixpkgs.nixlore.dev>
In-Reply-To: <280152.rc1506821757@nixpkgs.nixlore.dev>
References: <280152@nixpkgs.nixlore.dev> <280152.rc1506821757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280152#discussion_r1510014706
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
> @@ -36,23 +36,23 @@
> [...]
>  let
>    installed_testdir = "${placeholder "installedTests"}/libexec/installed-tests/flatpak-builder";
> -  installed_test_metadir = "${placeholder "installedTests"}/share/installed-tests/flatpak-builder";
> -in stdenv.mkDerivation rec {
> +in stdenv.mkDerivation (finalAttrs: {
>    pname = "flatpak-builder";
> -  version = "1.2.3";
> +  version = "1.4.0";

Bumped.
