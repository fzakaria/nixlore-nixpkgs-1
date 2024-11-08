From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Fri, 08 Nov 2024 18:19:20 +0000
Message-ID: <351093.rc1834871561@nixpkgs.nixlore.dev>
In-Reply-To: <351093.rc1820684450@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev> <351093.rc1820684450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#discussion_r1834871561
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22630,7 +22630,7 @@ with pkgs;
>      });
>  
>    libsForQt5 = (recurseIntoAttrs (import ./qt5-packages.nix {
> -    inherit lib __splicedPackages makeScopeWithSplicing' generateSplicesForMkScope pkgsHostTarget;
> +    inherit lib config __splicedPackages makeScopeWithSplicing' generateSplicesForMkScope pkgsHostTarget;

It is required to access config.allowAliases in applications/kde
