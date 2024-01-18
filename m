From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Thu, 18 Jan 2024 22:51:16 +0000
Message-ID: <281881.rc1458058279@nixpkgs.nixlore.dev>
In-Reply-To: <281881.r1830674249@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev> <281881.r1830674249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1458058279
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15039,6 +15039,8 @@ with pkgs;
>    xfsprogs = callPackage ../tools/filesystems/xfsprogs { };
>    libxfs = xfsprogs.dev;
>  
> +  xfs_undelete = callPackage ../tools/filesystems/xfs_undelete { };

Consider moving the package to `pkgs/by-name/xf/xfs_undelete/package.nix`. I think it's only a matter of short time before the CI won't allow the non-by-name locations anymore.
