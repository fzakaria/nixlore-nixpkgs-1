From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] satysfi: 0.0.10 -> 0.0.11
Date: Sun, 12 Jan 2025 03:53:04 +0000
Message-ID: <372315.rc1912361699@nixpkgs.nixlore.dev>
In-Reply-To: <372315.patch.758c8b613efb@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev> <372315.patch.758c8b613efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315#discussion_r1912361699
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18065,7 +18065,7 @@ with pkgs;
>  
>    sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
>  
> -  satysfi = callPackage ../tools/typesetting/satysfi {
> +  satysfi = callPackage ../by-name/sa/satysfi/package.nix {

Remove this entry and ...
