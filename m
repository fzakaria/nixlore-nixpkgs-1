From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Thu, 10 Apr 2025 18:41:35 +0000
Message-ID: <395724.rc2038066467@nixpkgs.nixlore.dev>
In-Reply-To: <395724.rc2037102202@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev> <395724.rc2037102202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#discussion_r2038066467
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -638,15 +636,12 @@ stdenv.mkDerivation (
>  
>      nativeBuildInputs =
>        [
> +        autoreconfHook

I was able to build a ghcjs cross compiler, so it seems to be alright.
