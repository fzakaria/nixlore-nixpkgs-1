From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: rename to oscar
Date: Mon, 24 Jun 2024 01:50:54 +0000
Message-ID: <320361.rc1650250728@nixpkgs.nixlore.dev>
In-Reply-To: <320361.rc1643695698@nixpkgs.nixlore.dev>
References: <320361@nixpkgs.nixlore.dev> <320361.rc1643695698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320361#discussion_r1650250728
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39776,7 +39776,7 @@ with pkgs;
>  
>    opkg-utils = callPackage ../tools/package-management/opkg-utils { };
>  
> -  OSCAR = qt5.callPackage ../applications/misc/OSCAR { };
> +  oscar = qt5.callPackage ../applications/misc/oscar { };

check pkgs/by-name does not allow different callPackages
https://github.com/NixOS/nixpkgs/actions/runs/9638250489/job/26578660893
