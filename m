From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add support for experimental features
Date: Thu, 06 Jun 2024 11:54:14 +0000
Message-ID: <280554.rc1629380938@nixpkgs.nixlore.dev>
In-Reply-To: <280554.rc1467880153@nixpkgs.nixlore.dev>
References: <280554@nixpkgs.nixlore.dev> <280554.rc1467880153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280554#discussion_r1629380938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -201,6 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUSE_LIBHYPHEN=OFF"
>      "-DUSE_SOUP2=${cmakeBool (lib.versions.major libsoup.version == "2")}"
>      "-DUSE_LIBSECRET=${cmakeBool withLibsecret}"
> +    "-DENABLE_EXPERIMENTAL_FEATURES=${cmakeBool enableExperimental}"

TBH this is just a drip on a wet stone. We are rebuilding things all the time and this is below 100 packages, not worth it.
