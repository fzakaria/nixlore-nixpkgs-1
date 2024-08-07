From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlclient: init at 4.16.0
Date: Wed, 07 Aug 2024 17:28:38 +0000
Message-ID: <293173.rc1707516497@nixpkgs.nixlore.dev>
In-Reply-To: <293173.patch.997f4fedd58b@nixpkgs.nixlore.dev>
References: <293173@nixpkgs.nixlore.dev> <293173.patch.997f4fedd58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293173#discussion_r1707516497
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5433,6 +5433,8 @@ with pkgs;
>  
>    fx = callPackage ../development/tools/fx { };
>  
> +  tlclient = callPackage ../applications/networking/remote/tlclient { };

...and remove this entry.
