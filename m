From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doom-bcc: 2018-01-04 -> zt-bcc 0.9.0
Date: Fri, 13 Dec 2024 19:14:13 +0000
Message-ID: <332951.rc1884376647@nixpkgs.nixlore.dev>
In-Reply-To: <332951.patch.bd493d3f9089@nixpkgs.nixlore.dev>
References: <332951@nixpkgs.nixlore.dev> <332951.patch.bd493d3f9089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332951#discussion_r1884376647
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35523,7 +35523,7 @@ with pkgs;
>  
>    fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
>  
> -  doom-bcc = callPackage ../games/doom-ports/zdoom/bcc-git.nix { };
> +  zt-bcc = callPackage ../games/doom-ports/zdoom/zt-bcc.nix { };

This is a good time to move the new package to pkgs/by-name.
