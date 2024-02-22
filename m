From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.4.0 -> 4.5.0
Date: Thu, 22 Feb 2024 10:04:48 +0000
Message-ID: <290398.rc1498985638@nixpkgs.nixlore.dev>
In-Reply-To: <290398.rc1497568978@nixpkgs.nixlore.dev>
References: <290398@nixpkgs.nixlore.dev> <290398.rc1497568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290398#discussion_r1498985638
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -41,7 +41,7 @@ let
>    };
>  
>    backends = {
> -    inherit freeimage libtiff libpng librsvg libheif;
> +    inherit libtiff libpng librsvg libheif libjxl;

You are right.
I thought I had tested that, and I got `error: Package ‘freeimage-unstable-2021-11-01’ in […] is marked as insecure, refusing to evaluate.`, but I must have made a mistake in my test.
Let's fix it :)
