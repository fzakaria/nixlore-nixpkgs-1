From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.1 -> 2.25.2
Date: Thu, 04 Jul 2024 12:55:13 +0000
Message-ID: <321753.rc1665674248@nixpkgs.nixlore.dev>
In-Reply-To: <321753.rc1665653485@nixpkgs.nixlore.dev>
References: <321753@nixpkgs.nixlore.dev> <321753.rc1665653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321753#discussion_r1665674248
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/geoserver/extensions.nix b/pkgs/servers/geospatial/geoserver/extensions.nix
> @@ -29,325 +29,325 @@ in
>  {
>    app-schema = mkGeoserverExtension {
>      name = "app-schema";
> -    version = "2.24.2"; # app-schema

Thanks, I see, all extensions versions are really the same. But point nr. 2 looks like a problem. We should be updating extensions from `2.25.1 -> 2.25.2`.
