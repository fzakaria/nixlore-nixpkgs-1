From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.5.0 -> 5.0
Date: Mon, 12 Feb 2024 20:04:55 +0000
Message-ID: <284378.rc1486711067@nixpkgs.nixlore.dev>
In-Reply-To: <284378.rc1485794776@nixpkgs.nixlore.dev>
References: <284378@nixpkgs.nixlore.dev> <284378.rc1485794776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284378#discussion_r1486711067
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -56,18 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.tests = [ raylib-games ];
>  
>    patches = [
> -    # Patch version in CMakeList to 4.5.0
> +    # Patch version in CMakeList to 5.0.0
>      # Remove this when updating to a new revision

The devs say they're going to update the version number next release: https://github.com/raysan5/raylib/issues/3639

Just keep the comment as-is, the patch should probably be removed next update.
