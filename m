From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 18:58:06 +0000
Message-ID: <357053.rc1857201041@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857180841@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857201041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xq/xquartz/system-fonts.nix b/pkgs/by-name/xq/xquartz/system-fonts.nix
> @@ -6,8 +6,6 @@ stdenv.mkDerivation {
>      xorg.mkfontdir xorg.mkfontscale
>    ];
>    buildCommand = ''
> -    source $stdenv/setup
> -

xquartz is only available on darwin, but I can't build xorg there. So I'm not sure how I am supposed to build this, but I'm sure that this can just be removed, similar to the one in k2pdfopt.
