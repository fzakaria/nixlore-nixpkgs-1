From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Fri, 09 May 2025 15:58:49 +0000
Message-ID: <405626.rc2081983817@nixpkgs.nixlore.dev>
In-Reply-To: <405626@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2081983817
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13338,6 +13338,8 @@ with pkgs;
>  
>    minitube = libsForQt5.callPackage ../applications/video/minitube { };
>  
> +  mini-redis = callPackage ../by-name/mi/mini-redis/package.nix { };

Not needed for by-name packages. This is why vet nixpkgs is unhappy.
```suggestion
```
