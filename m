From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2ttf: init at 2.0-unstable-2016-07-03
Date: Thu, 09 May 2024 13:19:16 +0000
Message-ID: <310328.rc1595443432@nixpkgs.nixlore.dev>
In-Reply-To: <310328.r2047940552@nixpkgs.nixlore.dev>
References: <310328@nixpkgs.nixlore.dev> <310328.r2047940552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310328#discussion_r1595443432
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4262,6 +4262,8 @@ with pkgs;
>  
>    bdf2sfd = callPackage ../tools/misc/bdf2sfd { };
>  
> +  bdf2ttf = callPackage ../tools/misc/bdf2ttf { };

please move the package to pkgs/by-name, and remove this line.
