From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Wed, 03 Jan 2024 18:24:38 +0000
Message-ID: <278225.rc1440776623@nixpkgs.nixlore.dev>
In-Reply-To: <278225.r1802868906@nixpkgs.nixlore.dev>
References: <278225@nixpkgs.nixlore.dev> <278225.r1802868906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278225#discussion_r1440776623
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29327,6 +29327,9 @@ with pkgs;
>  
>    fira-go = callPackage ../data/fonts/fira-go { };
>  
> +  fira-math = callPackage ../data/fonts/fira-math { };
> +  fira-math-next = callPackage ../data/fonts/fira-math/next.nix { };
> +

nit, new packages should probably go under the by-name tree.
