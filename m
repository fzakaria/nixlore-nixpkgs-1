From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraftia: init at 1.0
Date: Wed, 18 Oct 2023 14:26:18 +0000
Message-ID: <261705.rc1363986965@nixpkgs.nixlore.dev>
In-Reply-To: <261705@nixpkgs.nixlore.dev>
References: <261705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261705#discussion_r1363986965
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29651,6 +29651,8 @@ with pkgs;
>  
>    migu = callPackage ../data/fonts/migu { };
>  
> +  minecraftia = callPackage ../data/fonts/minecraftia { };

Please move the package to `pkgs/by-name/mi/minecraftia/package.nix` and drop this line, thanks.
