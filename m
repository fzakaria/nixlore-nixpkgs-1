From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.1 -> 2.25.2
Date: Fri, 05 Jul 2024 09:21:04 +0000
Message-ID: <321753.rc1666567334@nixpkgs.nixlore.dev>
In-Reply-To: <321753.rc1665653485@nixpkgs.nixlore.dev>
References: <321753@nixpkgs.nixlore.dev> <321753.rc1665653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321753#discussion_r1666567334
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/geoserver/extensions.nix b/pkgs/servers/geospatial/geoserver/extensions.nix
> @@ -29,325 +29,325 @@ in
>  {
>    app-schema = mkGeoserverExtension {
>      name = "app-schema";
> -    version = "2.24.2"; # app-schema

Yes, as discussed [here](https://github.com/NixOS/nixpkgs/pull/314489) we previously did not correctly update the extensions while updating the package itself. This got fixed and now, for the first time, everything is updated the the same version.
