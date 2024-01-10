From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Wed, 10 Jan 2024 18:46:10 +0000
Message-ID: <280084.rc1447789985@nixpkgs.nixlore.dev>
In-Reply-To: <280084.r1813882316@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.r1813882316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1447789985
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33054,6 +33054,8 @@ with pkgs;
>  
>    kotatogram-desktop-with-webkit = callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop/with-webkit.nix { };
>  
> +  kplex = callPackage ../applications/misc/kplex { };
> +

you can move the package into `pkgs/by-name/kp/kplex/package.nix` and delete this line, and it will be picked up by nixpkgs.
