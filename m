From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove references to deprecated `darwin.libobjc` stub
Date: Mon, 21 Apr 2025 09:32:47 +0000
Message-ID: <400402.rc2052188739@nixpkgs.nixlore.dev>
In-Reply-To: <400402.patch.954bb3bb037f@nixpkgs.nixlore.dev>
References: <400402@nixpkgs.nixlore.dev> <400402.patch.954bb3bb037f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400402#discussion_r2052188739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -167,7 +167,6 @@ self: super:
>  
>      FractalArt = overrideCabal (drv: {
>        librarySystemDepends = [
> -        darwin.libobjc
>        ] ++ (drv.librarySystemDepends or [ ]);
>      }) super.FractalArt;

The whole `FractalArt = ...` can now go away.
