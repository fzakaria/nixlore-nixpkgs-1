From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.7.5 -> 1.0.3
Date: Thu, 30 May 2024 06:07:42 +0000
Message-ID: <315143.rc1619995221@nixpkgs.nixlore.dev>
In-Reply-To: <315143.rc1619773481@nixpkgs.nixlore.dev>
References: <315143@nixpkgs.nixlore.dev> <315143.rc1619773481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315143#discussion_r1619995221
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -421,8 +421,6 @@ with pkgs;
>  
>    catppuccin-catwalk = callPackage ../development/tools/misc/catppuccin-catwalk { };
>  
> -  catppuccin-gtk = callPackage ../data/themes/catppuccin-gtk { };
> -

Ah, got it. I didn't notice the migration to `pkgs/by-name`.
