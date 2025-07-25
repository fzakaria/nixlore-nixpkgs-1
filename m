From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Fri, 25 Jul 2025 17:26:19 +0000
Message-ID: <424775.rc2231666522@nixpkgs.nixlore.dev>
In-Reply-To: <424775.rc2231660768@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev> <424775.rc2231660768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#discussion_r2231666522
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -131,20 +132,26 @@ stdenv.mkDerivation (finalAttrs: {
>      # We don't want the underlying GCC neither!
>      stdenv.cc.cc.stdenv.cc.cc
>    ];
> -  __structuredAttrs = true;
> +  __structuredAttrs = finalAttrs.separateDebugInfo;

static builds
