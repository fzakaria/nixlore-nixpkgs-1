From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Wed, 18 Dec 2024 01:44:13 +0000
Message-ID: <363124.rc1889478652@nixpkgs.nixlore.dev>
In-Reply-To: <363124.rc1888311566@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.rc1888311566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1889478652
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  adw-gtk3,
> +  gst_all_1,
> +  gnome-themes-extra,
> +  librsvg,
> +  fetchgit,
> +  qt5,
> +}:
> +stdenv.mkDerivation rec {

Related to this, is stdenv.mkDerivation correct for QT apps? It seems to work, but I've seen various references to "qt5.callPackage"
