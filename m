From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 19:02:56 +0000
Message-ID: <357053.rc1857207188@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857180841@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857207188
X-GitHub-Login: emilazy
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

XQuartz used to build, it’s just a regression. Probably wouldn’t be too hard to get it working again, although I don’t know if anyone cares enough to.
