From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove AndersonTorres from maintainers
Date: Wed, 12 Feb 2025 10:31:55 +0000
Message-ID: <381345.rc1952386567@nixpkgs.nixlore.dev>
In-Reply-To: <381345.patch.cab2a1296e68@nixpkgs.nixlore.dev>
References: <381345@nixpkgs.nixlore.dev> <381345.patch.cab2a1296e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381345#discussion_r1952386567
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
> @@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "gmic";
>      license = lib.licenses.cecill21;
>      maintainers = [
> -      lib.maintainers.AndersonTorres
> +      lib.maintainers.

Looks like this broke master :(
