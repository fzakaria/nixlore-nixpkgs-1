From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 17:21:59 +0000
Message-ID: <307880.rc1676863217@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.7f1bc0d5c1d0@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.7f1bc0d5c1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676863217
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -58,10 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = targetPrefix + "binutils";
>    inherit version;
>  
> -  # HACK: Ensure that we preserve source from bootstrap binutils to not rebuild LLVM

I take it the hack is no longer necessary or are we introducing an LLVM rebuild?
