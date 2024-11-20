From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: 3.3.0 -> 3.4.0
Date: Wed, 20 Nov 2024 06:42:47 +0000
Message-ID: <351558.rc1849638347@nixpkgs.nixlore.dev>
In-Reply-To: <351558.patch.c4009cf979ec@nixpkgs.nixlore.dev>
References: <351558@nixpkgs.nixlore.dev> <351558.patch.c4009cf979ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351558#discussion_r1849638347
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-qml/default.nix b/pkgs/development/libraries/mapbox-gl-qml/default.nix
> @@ -1,38 +1,48 @@
> [...]
> -, qtlocation
> -, maplibre-gl-native
> +{
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  maplibre-native-qt,
> +  qtbase,

nit: qtbase seems unused?
