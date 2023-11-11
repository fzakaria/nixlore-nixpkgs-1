From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microbin: import few fixes from PRs
Date: Sat, 11 Nov 2023 19:30:18 +0000
Message-ID: <266554.rc1390275279@nixpkgs.nixlore.dev>
In-Reply-To: <266554.rc1390273675@nixpkgs.nixlore.dev>
References: <266554@nixpkgs.nixlore.dev> <266554.rc1390273675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266554#discussion_r1390275279
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microbin/default.nix b/pkgs/servers/microbin/default.nix
> @@ -21,6 +23,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-7GSgyh2aJ2f8pozoh/0Yxzbk8Wg3JYuqSy/34ywAc2s=";
>  
> +  patches = lib.optionals (!noPatches) [ ./211.patch ./215.patch ];

didn't know how to properly fetchpatch whole pr and survive pushes to it :) thanks
