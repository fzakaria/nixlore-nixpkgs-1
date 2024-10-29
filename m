From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Tue, 29 Oct 2024 12:14:42 +0000
Message-ID: <351093.rc1820684450@nixpkgs.nixlore.dev>
In-Reply-To: <351093.patch.747f20bccf04@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev> <351093.patch.747f20bccf04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#discussion_r1820684450
X-GitHub-Login: K900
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

Unnecessary?
