From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] rename packages to fit package naming conventions
Date: Wed, 12 Jun 2024 13:46:31 +0000
Message-ID: <319219.rc1636496835@nixpkgs.nixlore.dev>
In-Reply-To: <319219.patch.dbc5a628da23@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev> <319219.patch.dbc5a628da23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219#discussion_r1636496835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3189,8 +3189,6 @@ with pkgs;
>  
>    aptly = callPackage ../tools/misc/aptly { };
>  
> -  ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { };

This will break the update script https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/ArchiSteamFarm/update.sh
