From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-cloud-agent: init at 1.13.0
Date: Tue, 12 Mar 2024 17:06:52 +0000
Message-ID: <294366.rc1521837232@nixpkgs.nixlore.dev>
In-Reply-To: <294366.rc1518406819@nixpkgs.nixlore.dev>
References: <294366@nixpkgs.nixlore.dev> <294366.rc1518406819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294366#discussion_r1521837232
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40802,6 +40802,8 @@ with pkgs;
>  
>    terraform-backend-git = callPackage ../applications/networking/cluster/terraform-backend-git { };
>  
> +  terraform-cloud-agent = callPackage ../tools/infrastructure/terraform-cloud-agent {};

Addressed in [586c570](https://github.com/NixOS/nixpkgs/pull/294366/commits/586c5704fa7586291bcb43c4bf20975c91a426dd).
