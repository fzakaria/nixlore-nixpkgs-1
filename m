From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd10: remove
Date: Sat, 18 Nov 2023 14:36:55 +0000
Message-ID: <268094.rc1398219354@nixpkgs.nixlore.dev>
In-Reply-To: <268094.patch.2ab4e5cb2542@nixpkgs.nixlore.dev>
References: <268094@nixpkgs.nixlore.dev> <268094.patch.2ab4e5cb2542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268094#discussion_r1398219354
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25669,8 +25669,6 @@ with pkgs;
>  
>    xsimd = callPackage ../development/libraries/xsimd { };
>  
> -  xsimd10 = callPackage ../development/libraries/xsimd/10.nix { };

Don't forget to add a corresponding throw.
