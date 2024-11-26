From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:41:22 +0000
Message-ID: <359342.rc1858985047@nixpkgs.nixlore.dev>
In-Reply-To: <359342.patch.27b65f6acb29@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.patch.27b65f6acb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858985047
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -141,4 +147,8 @@ in let
> [...]
>    pkgs = boot stages;
>  
> -in checked pkgs
> +in checked pkgs // {
> +  games = {
> +    ninvaders = callPackage ../games/ninvaders {};
> +  };
> +}

Delete all of this
