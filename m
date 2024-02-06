From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Tue, 06 Feb 2024 11:35:57 +0000
Message-ID: <283527.rc1479632344@nixpkgs.nixlore.dev>
In-Reply-To: <283527.rc1478636036@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev> <283527.rc1478636036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#discussion_r1479632344
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -482,6 +484,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withGme "libgme")
>      (enableFeature withGnutls "gnutls")
>      (enableFeature withGsm "libgsm")
> +    (optionalString (lib.versionAtLeast finalAttrs.version "6.1") (enableFeature withHarfbuzz "libharfbuzz"))

Done
