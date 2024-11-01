From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: update own packages to the new apple-sdk pattern
Date: Fri, 01 Nov 2024 09:53:19 +0000
Message-ID: <352719.rc1825648548@nixpkgs.nixlore.dev>
In-Reply-To: <352719.rc1825212025@nixpkgs.nixlore.dev>
References: <352719@nixpkgs.nixlore.dev> <352719.rc1825212025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352719#discussion_r1825648548
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -65,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals stdenv.hostPlatform.isLinux [
>      lsb-release
>      copyDesktopItems
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +  ] ++ lib.optional stdenv.hostPlatform.isDarwin [

Fixed, thank you!
