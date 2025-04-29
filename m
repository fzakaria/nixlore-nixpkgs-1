From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Tue, 29 Apr 2025 06:30:34 +0000
Message-ID: <401159.rc2065590682@nixpkgs.nixlore.dev>
In-Reply-To: <401159.patch.38edd1aa6fed@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.patch.38edd1aa6fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2065590682
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -13,6 +13,32 @@
>  
>  let
>    cfg = config.services.desktopManager.cosmic;
> +  # **ONLY ADD PACKAGES WITHOUT WHICH COSMIC CRASHES, NOTHING ELSE**

Does this really match the current list of packages? It's been a little while since I checked but last time I could run cosmic-comp without crashing without any other packages.
