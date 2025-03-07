From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Fri, 07 Mar 2025 17:16:34 +0000
Message-ID: <367406.rc1985423349@nixpkgs.nixlore.dev>
In-Reply-To: <367406.rc1925827924@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.rc1925827924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r1985423349
X-GitHub-Login: SuperSandro2000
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

If it was exposed in top-level then yes, otherwise no.
