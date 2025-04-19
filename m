From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Sat, 19 Apr 2025 22:04:41 +0000
Message-ID: <400164.rc2051589235@nixpkgs.nixlore.dev>
In-Reply-To: <400164.rc2051587626@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev> <400164.rc2051587626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#discussion_r2051589235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -502,11 +530,11 @@ We will modify the derivation above to add a symlink to our repository so that i
> [...]
>  }:
> -# pick a repository derivation, here we will use buildMaven
>  let
> +  # pick a repository derivation, here we will use buildMaven
>    repository = callPackage ./build-maven-repository.nix { };
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Fixed, thanks !
