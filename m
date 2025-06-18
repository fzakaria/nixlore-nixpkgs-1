From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Unpin TLS library, apply patch
Date: Wed, 18 Jun 2025 09:24:23 +0000
Message-ID: <417682.rc2154117168@nixpkgs.nixlore.dev>
In-Reply-To: <417682.rc2153864171@nixpkgs.nixlore.dev>
References: <417682@nixpkgs.nixlore.dev> <417682.rc2153864171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417682#discussion_r2154117168
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
> @@ -27,6 +27,16 @@ pkgs.haskell.packages.ghc96.override {
>                --prefix PATH ':' ${lib.makeBinPath [ nodejs ]}
>            '';
>  
> +          patches = [
> +            # Fix TLS compatibility issues with package.elm-lang.org

it's vendored now.
