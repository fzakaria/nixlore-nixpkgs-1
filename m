From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.1.0 -> 18.2.0
Date: Tue, 16 Apr 2024 06:46:01 +0000
Message-ID: <304292.rc1566803442@nixpkgs.nixlore.dev>
In-Reply-To: <304292.patch.e17fe7b7ea22@nixpkgs.nixlore.dev>
References: <304292@nixpkgs.nixlore.dev> <304292.patch.e17fe7b7ea22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304292#discussion_r1566803442
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -10,20 +10,16 @@
> [...]
>    };
>  
> -  # TODO: unify this to one hash because updater do not support this
> -  cargoHash =
> -    if stdenv.isLinux
> -    then "sha256-LKHBXm9ZThX96JjxJb8d7cRdhWL1t/3aG3Qq1TYBC74="
> -    else "sha256-RSkC062XB5zy3lmI0OQhJfJ6FqFWXhpMPNIIqbrrlso=";
> +  cargoHash = "sha256-KMH19Op7uyb3Z/cjT6bdmO+JEp1o2n6rWRNYmn1+0hE=";

darwin hash is ´sha256-mBOyo6bKipMfmsowQujeUpog12jXAiqx5CtkwCxquRU=´
