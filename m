From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discover-overlay: init at 0.7.0
Date: Thu, 11 Apr 2024 15:24:15 +0000
Message-ID: <295938.rc1561216283@nixpkgs.nixlore.dev>
In-Reply-To: <295938.r1994528063@nixpkgs.nixlore.dev>
References: <295938@nixpkgs.nixlore.dev> <295938.r1994528063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295938#discussion_r1561216283
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41617,4 +41617,6 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  discovery-overlay = callPackage ../by-name/di/discover-overlay/package.nix { };

These lines can be removed due to `by-name`
