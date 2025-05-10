From: "no-materials" <no-materials@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Sat, 10 May 2025 11:31:58 +0000
Message-ID: <405626.rc2083119113@nixpkgs.nixlore.dev>
In-Reply-To: <405626.rc2081983817@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.rc2081983817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2083119113
X-GitHub-Login: no-materials
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13338,6 +13338,8 @@ with pkgs;
>  
>    minitube = libsForQt5.callPackage ../applications/video/minitube { };
>  
> +  mini-redis = callPackage ../by-name/mi/mini-redis/package.nix { };

Ah thanks for catching that :+1:
