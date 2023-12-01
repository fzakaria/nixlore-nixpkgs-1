From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trigger-control: unstable-2023-06-18 -> 1.5.1
Date: Fri, 01 Dec 2023 04:43:17 +0000
Message-ID: <271340.rc1411597230@nixpkgs.nixlore.dev>
In-Reply-To: <271340.patch.be94fe030857@nixpkgs.nixlore.dev>
References: <271340@nixpkgs.nixlore.dev> <271340.patch.be94fe030857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271340#discussion_r1411597230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trigger-control/package.nix b/pkgs/by-name/tr/trigger-control/package.nix
> @@ -41,6 +43,8 @@ stdenv.mkDerivation rec {
>      libdecor
>    ];
>  
> +  patches = [ ./clang.patch ];

can you make a PR with this change at https://github.com/Etaash-mathamsetty/trigger-control then use fetchpatch to and the commit hash to patch the code and add a comment referencing the PR?
