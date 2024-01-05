From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Fri, 05 Jan 2024 20:47:56 +0000
Message-ID: <278984.rc1443354396@nixpkgs.nixlore.dev>
In-Reply-To: <278984.patch.d586d4dcef6f@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.patch.d586d4dcef6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1443354396
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27780,7 +27780,7 @@ with pkgs;
>  
>    dmraid = callPackage ../os-specific/linux/dmraid { lvm2 = lvm2_dmeventd; };
>  
> -  drbd = callPackage ../os-specific/linux/drbd { };
> +  drbd = callPackage ../os-specific/linux/drbd/utils.nix { };

Thanks for keeping the pkg name!
