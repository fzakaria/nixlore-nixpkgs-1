From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.23.6 -> 1.24.0; pymupdf: 1.23.16 -> 1.24.0
Date: Mon, 25 Mar 2024 18:35:36 +0000
Message-ID: <298978.rc1538066850@nixpkgs.nixlore.dev>
In-Reply-To: <298978.patch.d493ad99f621@nixpkgs.nixlore.dev>
References: <298978@nixpkgs.nixlore.dev> <298978.patch.d493ad99f621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298978#discussion_r1538066850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -37,41 +36,28 @@
> [...]
>  , mupdf
>  }:
>  
>  assert enablePython -> enableCxx;
>  
> -let
> -
> -  freeglut-mupdf = freeglut.overrideAttrs (old: rec {

I'd be happy to remove this in my PR as well. What made you remove it?
