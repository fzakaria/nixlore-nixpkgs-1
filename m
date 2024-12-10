From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Tue, 10 Dec 2024 10:33:30 +0000
Message-ID: <355116.rc1877821594@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2491834589@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2491834589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1877821594
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -271,6 +271,8 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
>  
>    sierra-breeze-enhanced = callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced { useQt5 = true; };
>  
> +  slicer3d = callPackage ../applications/science/biology/slicer3d { };

The Qt 5 package set is for *components* relating to the Qt framework and not downstream applications. This should be in toplevel and moved to pkgs/by-name.
