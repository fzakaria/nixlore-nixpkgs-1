From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.4.0 -> 4.5.0
Date: Wed, 21 Feb 2024 22:31:44 +0000
Message-ID: <290398.rc1498393109@nixpkgs.nixlore.dev>
In-Reply-To: <290398.rc1497568978@nixpkgs.nixlore.dev>
References: <290398@nixpkgs.nixlore.dev> <290398.rc1497568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290398#discussion_r1498393109
X-GitHub-Login: eclairevoyant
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

What's the concern leaving it in the argument list? If it's not enabled, as far as I see, there's no issues.
