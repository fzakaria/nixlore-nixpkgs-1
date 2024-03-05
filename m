From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add LERC support
Date: Tue, 05 Mar 2024 19:24:07 +0000
Message-ID: <290556.rc1513379679@nixpkgs.nixlore.dev>
In-Reply-To: <290556.rc1502432036@nixpkgs.nixlore.dev>
References: <290556@nixpkgs.nixlore.dev> <290556.rc1502432036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290556#discussion_r1513379679
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
>  
>    # TODO: opengl support (bogus configure detection)
>    propagatedBuildInputs = [
> +    lerc

~~I've changed `lerc` to a `buildInput`.~~ Does it make sense to merge this before #292568, or should they go in together?
