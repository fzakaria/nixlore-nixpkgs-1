From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next: init at 0.90.4
Date: Thu, 31 Oct 2024 08:15:32 +0000
Message-ID: <348144.rc1824050575@nixpkgs.nixlore.dev>
In-Reply-To: <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
References: <348144@nixpkgs.nixlore.dev> <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348144#discussion_r1824050575
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13066,6 +13066,11 @@ with pkgs;
>      trilium-server
>      ;
>  
> +  inherit (callPackage ../applications/office/trilium-next {})
> +    trilium-next-desktop
> +    trilium-next-server
> +    ;

should be in pkgs/by-name
