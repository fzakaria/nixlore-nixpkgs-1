From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Unpin TLS library, apply patch
Date: Wed, 18 Jun 2025 09:33:29 +0000
Message-ID: <417682.rc2154137475@nixpkgs.nixlore.dev>
In-Reply-To: <417682.patch.579dcf287105@nixpkgs.nixlore.dev>
References: <417682@nixpkgs.nixlore.dev> <417682.patch.579dcf287105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417682#discussion_r2154137475
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/tls-compatibility.patch b/pkgs/development/compilers/elm/packages/ghc9_6/tls-compatibility.patch
> @@ -0,0 +1,81 @@
> [...]
> +         directory,
> +         edit-distance,
> +         file-embed,
> +@@ -229,6 +231,7 @@ Executable elm
> +         snap-server,
> +         template-haskell,
> +         time,
> ++        tls,

I was afraid this might invalidate file produced by cabal2nix but it seems these dependecies probably were transitive dependecies.
