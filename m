From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: fix darwin build
Date: Wed, 15 May 2024 09:44:33 +0000
Message-ID: <311148.rc1601319423@nixpkgs.nixlore.dev>
In-Reply-To: <311148.rc1601291793@nixpkgs.nixlore.dev>
References: <311148@nixpkgs.nixlore.dev> <311148.rc1601291793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311148#discussion_r1601319423
X-GitHub-Login: TomaSajt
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

I don't have a Mac either, I'm just trying to work off of the hydra/CI logs and see if the CI passes (it does not, not sure why). If I can't get it to work I'll close this.
