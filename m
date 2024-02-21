From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcticons-sans: init at 0.580
Date: Wed, 21 Feb 2024 21:39:11 +0000
Message-ID: <278709.rc1498346404@nixpkgs.nixlore.dev>
In-Reply-To: <278709.r1894467137@nixpkgs.nixlore.dev>
References: <278709@nixpkgs.nixlore.dev> <278709.r1894467137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278709#discussion_r1498346404
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/arcticons-sans/default.nix b/pkgs/data/fonts/arcticons-sans/default.nix
> @@ -0,0 +1,29 @@
> +{ fetchzip, lib, stdenvNoCC }:

```suggestion
{ lib
, stdenvNoCC 
, fetchzip
}:
```
small formatting thing
