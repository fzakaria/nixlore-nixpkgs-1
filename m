From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidcheck: Build shared/static following defaults
Date: Fri, 24 Nov 2023 14:57:18 +0000
Message-ID: <269064.rc1404440523@nixpkgs.nixlore.dev>
In-Reply-To: <269064.rc1404283014@nixpkgs.nixlore.dev>
References: <269064@nixpkgs.nixlore.dev> <269064.rc1404283014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269064#discussion_r1404440523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -113,6 +113,13 @@ let
>      hash = "sha256-s1ybRFCjQaSGj7LKu0Z5g7UiHqdJGeD+iPoQL0vaiS0=";
>    };
>  
> +  patch-rapidcheck-shared = fetchpatch2 {

I don't think it really matters, just that the normalisation is just slightly different and has a few bug fixes so not all hashes are compatible.
