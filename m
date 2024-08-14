From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: init at 4.0.2
Date: Wed, 14 Aug 2024 09:02:48 +0000
Message-ID: <334559.rc1716565459@nixpkgs.nixlore.dev>
In-Reply-To: <334559.r2237574618@nixpkgs.nixlore.dev>
References: <334559@nixpkgs.nixlore.dev> <334559.r2237574618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334559#discussion_r1716565459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5436,7 +5436,7 @@ with pkgs;
>  
>    ifm = callPackage ../tools/graphics/ifm { };
>  
> -  ifm-web = callPackage ../by-name/if/ifm-web/package.nix { };

This line is not required and is done by nixpkgs code already.
