From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Fri, 15 Nov 2024 21:54:06 +0000
Message-ID: <354555.rc1844563833@nixpkgs.nixlore.dev>
In-Reply-To: <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844563833
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17347,9 +17347,7 @@ with pkgs;
>      buildShareware = true;
>    };
>  
> -  space-cadet-pinball = callPackage ../games/space-cadet-pinball {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa;
> -  };
> +  space-cadet-pinball = callPackage ../games/space-cadet-pinball { };

could you move this to `pkgs/by-name`?
