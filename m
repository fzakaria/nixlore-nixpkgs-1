From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Wed, 26 Jun 2024 03:48:48 +0000
Message-ID: <322199.rc1653888366@nixpkgs.nixlore.dev>
In-Reply-To: <322199.rc1653475385@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev> <322199.rc1653475385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#discussion_r1653888366
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -1,52 +1,84 @@
> [...]
>  
>    postInstall = ''
>      mv $out/share/php/${pname}/* $out/
> -    rm -R $out/share $out/storage $out/bootstrap/cache $out/public
> -    cp -a ${assets} $out/public
> +    rm -R $out/share $out/storage $out/bootstrap/cache
>      ln -s ${dataDir}/storage $out/storage
>      ln -s ${dataDir}/cache $out/bootstrap/cache

Done!
