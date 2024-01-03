From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:36:07 +0000
Message-ID: <278454.rc1440460291@nixpkgs.nixlore.dev>
In-Reply-To: <278454.r1801983666@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.r1801983666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440460291
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5973,6 +5973,8 @@ with pkgs;
>  
>    maxcso = callPackage ../tools/archivers/maxcso { };
>  
> +  mealie = callPackage ../servers/web-apps/mealie { };
> +

Please package it in `pkgs/by-name`, which is preferred for new packages.
