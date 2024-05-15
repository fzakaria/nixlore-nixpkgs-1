From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: fix darwin build
Date: Wed, 15 May 2024 09:24:55 +0000
Message-ID: <311148.rc1601291793@nixpkgs.nixlore.dev>
In-Reply-To: <311148.patch.c690f5a7776f@nixpkgs.nixlore.dev>
References: <311148@nixpkgs.nixlore.dev> <311148.patch.c690f5a7776f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311148#discussion_r1601291793
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neverest/package.nix b/pkgs/by-name/ne/neverest/package.nix
> @@ -34,7 +34,43 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  NetFS
> +  OpenCL
> +  OpenGL
> +  QuartzCore
> +  Security
> +  ServiceManagement
> +  SystemConfiguration
> +  ])

How come do we need all those frameworks? Is there any other Nix package with such definition?
