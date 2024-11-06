From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Wed, 06 Nov 2024 18:38:57 +0000
Message-ID: <347776.rc1831536593@nixpkgs.nixlore.dev>
In-Reply-To: <347776.rc1811579036@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.rc1811579036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1831536593
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,57 @@
> +{
> +  runCommand,
> +  buildEnv,
> +  makeWrapper,
> +  lib,
> +}:
> +rec {

No, the `makeCustomizable` function used inside its own (`override`, `overrideAttrs` and `customize` methods of its result)
