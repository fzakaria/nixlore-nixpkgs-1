From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add support for experimental features
Date: Tue, 26 Mar 2024 06:55:29 +0000
Message-ID: <280554.rc1538674143@nixpkgs.nixlore.dev>
In-Reply-To: <280554.rc1467880153@nixpkgs.nixlore.dev>
References: <280554@nixpkgs.nixlore.dev> <280554.rc1467880153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280554#discussion_r1538674143
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -201,6 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUSE_LIBHYPHEN=OFF"
>      "-DUSE_SOUP2=${cmakeBool (lib.versions.major libsoup.version == "2")}"
>      "-DUSE_LIBSECRET=${cmakeBool withLibsecret}"
> +    "-DENABLE_EXPERIMENTAL_FEATURES=${cmakeBool enableExperimental}"

@lilyinstarlight Are you OK with this proposal, IMHO it LGTM.
