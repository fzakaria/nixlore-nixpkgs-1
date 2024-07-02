From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: update to 4.7.0, drop all the old versions
Date: Tue, 02 Jul 2024 00:04:44 +0000
Message-ID: <323822.rc1661650709@nixpkgs.nixlore.dev>
In-Reply-To: <323822.patch.a1614c9d561e@nixpkgs.nixlore.dev>
References: <323822@nixpkgs.nixlore.dev> <323822.patch.a1614c9d561e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323822#discussion_r1661650709
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19317,10 +19317,7 @@ with pkgs;
>  
>    sca2d = callPackage ../development/tools/sca2d {  };
>  
> -  scons = scons_4_5_2;
> -  scons_3_1_2 = callPackage ../development/tools/build-managers/scons/3.1.2.nix { };
> -  scons_4_1_0 = callPackage ../development/tools/build-managers/scons/4.1.0.nix { };
> -  scons_4_5_2 = callPackage ../development/tools/build-managers/scons/4.5.2.nix { };
> +  scons = callPackage ../development/tools/build-managers/scons { };

Migrate this to by-name
