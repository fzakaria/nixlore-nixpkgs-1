From: "ivarmedi" <ivarmedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 3.0.2 -> 3.1.0
Date: Mon, 09 Dec 2024 15:37:25 +0000
Message-ID: <361774.rc1876210389@nixpkgs.nixlore.dev>
In-Reply-To: <361774.patch.a95c46c80180@nixpkgs.nixlore.dev>
References: <361774@nixpkgs.nixlore.dev> <361774.patch.a95c46c80180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361774#discussion_r1876210389
X-GitHub-Login: ivarmedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emulationstation-de/package.nix b/pkgs/by-name/em/emulationstation-de/package.nix
> @@ -37,36 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    # Desktop file
> -    mkdir -p $out/share/applications
> -    cp ../es-app/assets/org.es_de.frontend.desktop $out/share/applications/
> -
> -    # Icon
> -    mkdir -p $out/share/icons/hicolor/scalable/apps
> -    cp ../es-app/assets/org.es_de.frontend.svg $out/share/icons/hicolor/scalable/apps/

I understand that the way it currently works is not ideal, but I think we still want to copy over the icon and desktop. I haven't really kept up with my Nixing lately, so please correct me if it's perhaps happening automatically?
