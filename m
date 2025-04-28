From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsviz: 0.9.4 -> 0.11.1
Date: Mon, 28 Apr 2025 05:31:50 +0000
Message-ID: <400601.rc2062913274@nixpkgs.nixlore.dev>
In-Reply-To: <400601.patch.3953f9442c35@nixpkgs.nixlore.dev>
References: <400601@nixpkgs.nixlore.dev> <400601.patch.3953f9442c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400601#discussion_r2062913274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3171,7 +3171,7 @@ with pkgs;
>  
>    deluge-2_x = deluge;
>  
> -  dnsviz = python3Packages.callPackage ../tools/networking/dnsviz { };
> +  dnsviz = callPackage ../tools/networking/dnsviz { };

Perhaps we can move it to `pkgs/by-name` now ?
