From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Thu, 01 Feb 2024 23:34:19 +0000
Message-ID: <280874.rc1475305606@nixpkgs.nixlore.dev>
In-Reply-To: <280874.patch.02f487b9f689@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev> <280874.patch.02f487b9f689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#discussion_r1475305606
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29028,6 +29028,8 @@ with pkgs;
>  
>    ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
>  
> +  antu-icon-theme = callPackage ../data/icons/antu-icon-theme { };

I believe these would have to go to [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) now.
