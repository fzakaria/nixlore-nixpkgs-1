From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Wed, 05 Feb 2025 07:37:12 +0000
Message-ID: <379452.rc1942374358@nixpkgs.nixlore.dev>
In-Reply-To: <379452.rc1942322477@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.rc1942322477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1942374358
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -267,6 +267,10 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  butler = callPackage ../by-name/bu/butler/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa;
> +  };
> +

It's automatically detected by the by-name mechanism. See pkgs/by-name/README.md
