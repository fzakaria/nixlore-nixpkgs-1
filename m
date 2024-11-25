From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 18:46:02 +0000
Message-ID: <357053.rc1857180841@nixpkgs.nixlore.dev>
In-Reply-To: <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857180841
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

Same here, re `buildCommand`. That should just not be required.
