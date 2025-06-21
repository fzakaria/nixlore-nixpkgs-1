From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 14:05:30 +0000
Message-ID: <418499.rc2160046742@nixpkgs.nixlore.dev>
In-Reply-To: <418499.rc2160046187@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev> <418499.rc2160046187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#discussion_r2160046742
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
>      with python3Packages;
>      [
>        rdflib
> -      pyliblo

Surpringly no. I managed to compile, run and get audio out of Carla without pyliblo. Unfortunately I do not have enough experience with Carla or OSC and could not say if any important functionality is lost from this
