From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 17 Jul 2025 03:53:48 +0000
Message-ID: <415996.rc2212151425@nixpkgs.nixlore.dev>
In-Reply-To: <415996.rc2211967187@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev> <415996.rc2211967187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2212151425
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

This was one of the first changes I made, I have a tendencies to miss key details like the fact it was manifold. I'll investigate this.
