From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmake: 20240301 -> 20240520
Date: Mon, 03 Jun 2024 17:17:10 +0000
Message-ID: <316030.rc1624806967@nixpkgs.nixlore.dev>
In-Reply-To: <316030.rc1624783478@nixpkgs.nixlore.dev>
References: <316030@nixpkgs.nixlore.dev> <316030.rc1624783478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316030#discussion_r1624806967
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
> @@ -96,10 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postCheck
>    '';
>  
> -  strictDeps = true;
> -
> -  setupHook = ./setup-hook.sh;

d'oh!
