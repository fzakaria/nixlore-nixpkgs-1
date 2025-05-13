From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: 3.4.2 -> unstable-2025-06-04, add support for Qt
Date: Tue, 13 May 2025 01:49:45 +0000
Message-ID: <361809.rc2085781176@nixpkgs.nixlore.dev>
In-Reply-To: <361809.patch.5dc502e01095@nixpkgs.nixlore.dev>
References: <361809@nixpkgs.nixlore.dev> <361809.patch.5dc502e01095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361809#discussion_r2085781176
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gImageReader/package.nix b/pkgs/by-name/gi/gImageReader/package.nix
> @@ -51,40 +56,53 @@ stdenv.mkDerivation rec {
>      intltool
>      pkg-config
>      pythonEnv
> -
> -    # Gtk specific
> -    wrapGAppsHook3
> +    enchant
> +    wrapQtAppsHook

do we still need it when withQt6 is false ?
