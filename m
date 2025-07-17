From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 17 Jul 2025 04:02:41 +0000
Message-ID: <415996.rc2212195959@nixpkgs.nixlore.dev>
In-Reply-To: <415996.rc2211967187@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev> <415996.rc2211967187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2212195959
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -231,6 +239,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      [
>        alembic
>        boost
> +      clipper2

okay so putting clipper2 in to `propagatedBuildInputs` seems to fix this, wonder what changed about blender to require this.
