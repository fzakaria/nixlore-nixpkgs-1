From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-cloud-agent: init at 1.13.0
Date: Fri, 08 Mar 2024 23:23:43 +0000
Message-ID: <294366.rc1518406819@nixpkgs.nixlore.dev>
In-Reply-To: <294366@nixpkgs.nixlore.dev>
References: <294366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294366#discussion_r1518406819
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40802,6 +40802,8 @@ with pkgs;
>  
>    terraform-backend-git = callPackage ../applications/networking/cluster/terraform-backend-git { };
>  
> +  terraform-cloud-agent = callPackage ../tools/infrastructure/terraform-cloud-agent {};

heads up that new packages should be added to `pkgs/by-name` (new structure) and this line removed
