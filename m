From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.1 -> 2.25.2
Date: Thu, 04 Jul 2024 12:47:25 +0000
Message-ID: <321753.rc1665664634@nixpkgs.nixlore.dev>
In-Reply-To: <321753.rc1665653485@nixpkgs.nixlore.dev>
References: <321753@nixpkgs.nixlore.dev> <321753.rc1665653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321753#discussion_r1665664634
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/geoserver/extensions.nix b/pkgs/servers/geospatial/geoserver/extensions.nix
> @@ -29,325 +29,325 @@ in
>  {
>    app-schema = mkGeoserverExtension {
>      name = "app-schema";
> -    version = "2.24.2"; # app-schema

I guess https://sourceforge.net/projects/geoserver/files/GeoServer/2.25.2/extensions/ is self explanatory.
