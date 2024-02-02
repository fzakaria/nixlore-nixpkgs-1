From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 01:32:12 +0000
Message-ID: <285660.rc1475408432@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475369022@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475369022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475408432
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14780,6 +14780,8 @@ with pkgs;
>  
>    xfstests = callPackage ../tools/misc/xfstests { };
>  
> +  xppen = callPackage ../tools/misc/xppen { };

Thanks for pointing out that nixcon talk, it is quite insightful, I'm so glad nixpkgs is finally getting rid of the all-packages.nix joke I tend to tell people sometimes. Very happy very glad, I'm going to try it right now
