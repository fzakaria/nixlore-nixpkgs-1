From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 05:55:37 +0000
Message-ID: <278526.rc1479254483@nixpkgs.nixlore.dev>
In-Reply-To: <278526@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1479254483
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5775,6 +5775,8 @@ with pkgs;
>  
>    jellyseerr = callPackage ../servers/jellyseerr { };
>  
> +  overseerr = callPackage ../servers/overseerr { };

I believe it'd be more appropriate to place the package in `pkgs/by-name/...` instead of listing it here as there are no overrides being done here.
