From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 17 Jul 2025 01:47:48 +0000
Message-ID: <415996.rc2211967187@nixpkgs.nixlore.dev>
In-Reply-To: <415996.patch.fa478f30cd05@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev> <415996.patch.fa478f30cd05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2211967187
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -231,6 +239,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      [
>        alembic
>        boost
> +      clipper2

I’m somewhat surprised this is needed as it’s neither included in the [library changes](https://projects.blender.org/blender/blender/issues/136540) nor in [blender lib-source](https://projects.blender.org/blender/lib-source/src/branch/blender-v4.5-release/).
