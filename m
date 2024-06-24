From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azurite: init at 3.31.0
Date: Mon, 24 Jun 2024 16:41:01 +0000
Message-ID: <322187.rc1651329672@nixpkgs.nixlore.dev>
In-Reply-To: <322187.r2136295807@nixpkgs.nixlore.dev>
References: <322187@nixpkgs.nixlore.dev> <322187.r2136295807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322187#discussion_r1651329672
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3339,6 +3339,8 @@ with pkgs;
>  
>    azure-storage-azcopy = callPackage ../development/tools/azcopy { };
>  
> +  azurite = callPackage ../by-name/az/azurite.nix { };

This is not needed, you should put the expression in `pkgs/by-name/az/azurite/package.nix`, and it will be picked up by itself
