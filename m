From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.3-unstable-2024-04-09 -> 2.2.3-unstable-2024-04-20 [enables linux 6.8]
Date: Thu, 02 May 2024 21:14:23 +0000
Message-ID: <305682.rc1588400769@nixpkgs.nixlore.dev>
In-Reply-To: <305682.rc1588366329@nixpkgs.nixlore.dev>
References: <305682@nixpkgs.nixlore.dev> <305682.rc1588366329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305682#discussion_r1588400769
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -16,19 +16,19 @@ callPackage ./generic.nix args {
> [...]
>    # this package should point to a version / git revision compatible with the latest kernel release
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.3-unstable-2024-04-09";
> -  rev = "28520cad2500b60ce8653e431990e33f77ff08f7";
> +  version = "2.2.3-unstable-2024-04-20";
> +  rev = "f4f156157de3f61e55db0429b10c63d02226e115";

Indeed. This commit doesn’t follow the stated policy here. Current latest on the branch is `72e4996a54fe54b93bf1e667a5e60099375fe08f`.
