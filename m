From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 31 Dec 2023 07:00:11 +0000
Message-ID: <277814.rc1438836098@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1438769649@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1438769649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1438836098
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> +{ lib, stdenv, fetchFromGitHub, qt5 }:
> +
> +let
> +  version = "1.2a";
> +
> +  src = fetchFromGitHub {
> +    owner = "fabiobento512";
> +    name = "FRequest";

Please see the comment above.
