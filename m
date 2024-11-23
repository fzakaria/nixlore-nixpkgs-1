From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add mainProgram attribute to lisp compilers
Date: Sat, 23 Nov 2024 13:26:40 +0000
Message-ID: <358036.rc1855194587@nixpkgs.nixlore.dev>
In-Reply-To: <358036.patch.65f013da3a2d@nixpkgs.nixlore.dev>
References: <358036@nixpkgs.nixlore.dev> <358036.patch.65f013da3a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358036#discussion_r1855194587
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mkcl/default.nix b/pkgs/development/compilers/mkcl/default.nix
> @@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = with lib; {
> +    mainProgram = "mkcl";

all else being equal, we tend to sort these attribute sets alphabetically. not a strict requirement but while you're editing the commit message consider moving this to be between `platforms` and `maintainers` & same for the other files.
