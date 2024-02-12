From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] megapixels: 1.7.0 -> 1.8.0
Date: Mon, 12 Feb 2024 19:55:06 +0000
Message-ID: <288292.rc1486698456@nixpkgs.nixlore.dev>
In-Reply-To: <288292.patch.a74abfa17d81@nixpkgs.nixlore.dev>
References: <288292@nixpkgs.nixlore.dev> <288292.patch.a74abfa17d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288292#discussion_r1486698456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -27,15 +27,15 @@ let
>      ++ optionals jpgSupport [ graphicsmagick exiftool ]
>    );
>  in
> -stdenv.mkDerivation rec {
> -  pname = "megapixels";
> -  version = "1.7.0";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "Megapixels";

Isn't
```suggestion
  pname = "megapixels";
```
the convention?
