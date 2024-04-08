From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth-pro: more specific vulnerability description
Date: Mon, 08 Apr 2024 08:02:12 +0000
Message-ID: <302468.rc1555389554@nixpkgs.nixlore.dev>
In-Reply-To: <302468.patch.fa2d0c69d1a9@nixpkgs.nixlore.dev>
References: <302468@nixpkgs.nixlore.dev> <302468.patch.fa2d0c69d1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302468#discussion_r1555389554
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
> @@ -120,6 +120,6 @@ mkDerivation rec {
>      license = licenses.unfree;
>      maintainers = with maintainers; [ friedelino shamilton ];
>      platforms = platforms.linux;
> -    knownVulnerabilities = [ "Includes vulnerable bundled libraries." ];
> +    knownVulnerabilities = [ "Includes old and vulnerable versions of openssl, ffmpeg, gdal, and proj, which are included with Google Earth Pro." ];

```suggestion
    knownVulnerabilities = [ "Includes vulnerable versions of bundled libraries: openssl, ffmpeg, gdal, and proj." ];
```
