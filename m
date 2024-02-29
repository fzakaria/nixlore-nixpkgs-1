From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak-builder: 1.2.3 -> 1.4.2
Date: Thu, 29 Feb 2024 00:05:29 +0000
Message-ID: <280152.rc1506821757@nixpkgs.nixlore.dev>
In-Reply-To: <280152.patch.c0aefced56ec@nixpkgs.nixlore.dev>
References: <280152@nixpkgs.nixlore.dev> <280152.patch.c0aefced56ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280152#discussion_r1506821757
X-GitHub-Login: pbsds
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

Could you bump to 1.4.2?
