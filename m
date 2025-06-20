From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic: add orca (screen reader) support
Date: Fri, 20 Jun 2025 03:51:01 +0000
Message-ID: <417847.rc2157987626@nixpkgs.nixlore.dev>
In-Reply-To: <417847.rc2157265167@nixpkgs.nixlore.dev>
References: <417847@nixpkgs.nixlore.dev> <417847.rc2157265167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417847#discussion_r2157987626
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -13,6 +13,7 @@
>  
>  let
>    cfg = config.services.desktopManager.cosmic;
> +  notExcluded = pkg: (utils.disablePackageByName pkg config.environment.cosmic.excludePackages);

Addressed in the most recent force push.
