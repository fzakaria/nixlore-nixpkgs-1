From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 07:17:25 +0000
Message-ID: <415209.rc2135181569@nixpkgs.nixlore.dev>
In-Reply-To: <415209.r2909175350@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.r2909175350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2135181569
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1473,6 +1473,8 @@ with pkgs;
>  
>    winetricks = callPackage ../applications/emulators/wine/winetricks.nix { };
>  
> +  xenia-canary = callPackage ../by-name/xe/xenia-canary/package.nix { };

You don't need that for `pkgs/by-name` + callPackage unless you need to call the package in a different way/provide custom arguments
