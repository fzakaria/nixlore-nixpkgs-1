From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Wed, 04 Sep 2024 18:12:26 +0000
Message-ID: <263120.rc1744227823@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.8a7630460dce@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.8a7630460dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1744227823
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38848,7 +38848,7 @@ with pkgs;
>  
>    spacenav-cube-example = callPackage ../applications/misc/spacenav-cube-example { };
>  
> -  spnavcfg = callPackage ../applications/misc/spnavcfg { };
> +  spnavcfg = libsForQt5.callPackage ../applications/misc/spnavcfg { };

As I commented on the `spnavcfg` package, I'd much rather that the package contain the details about which version of qt is needed than `all-packages.nix`.
