From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] megapixels: 1.7.0 -> 1.8.0
Date: Tue, 13 Feb 2024 14:34:38 +0000
Message-ID: <288292.rc1487969604@nixpkgs.nixlore.dev>
In-Reply-To: <288292.rc1486698456@nixpkgs.nixlore.dev>
References: <288292@nixpkgs.nixlore.dev> <288292.rc1486698456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288292#discussion_r1487969604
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

> generally pname should be equal to attr

I agree.
