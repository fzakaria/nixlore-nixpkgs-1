From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Sun, 26 Jan 2025 13:54:50 +0000
Message-ID: <367406.rc1929781663@nixpkgs.nixlore.dev>
In-Reply-To: <367406.rc1925827924@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.rc1925827924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r1929781663
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10186,9 +10185,8 @@ with pkgs;
>  
>    opencv = opencv4;
>  
> -  openexr = openexr_2;
> -  openexr_2 = callPackage ../development/libraries/openexr { };

And for ilmbase as well, as it is part of the same source tree and will get removed as well, right?
