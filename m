From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owmods-cli: Add mono wrap and fix man pages install
Date: Wed, 20 Mar 2024 10:04:42 +0000
Message-ID: <294409.rc1531802138@nixpkgs.nixlore.dev>
In-Reply-To: <294409.patch.147344ca8d32@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev> <294409.patch.147344ca8d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409#discussion_r1531802138
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40452,7 +40452,7 @@ with pkgs;
>      jre = openjdk19; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    });
>  
> -  owmods-cli = callPackage ../applications/misc/owmods-cli {
> +  owmods-cli = callPackage ../games/owmods-cli {

Please move the package to `pkgs/by-name/ow/owmods-cli/package.nix` and remove this line, thanks.
