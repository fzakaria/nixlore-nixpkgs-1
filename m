From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_2: 2.2.4 -> 2.2.5
Date: Wed, 07 Aug 2024 06:37:25 +0000
Message-ID: <332848.rc1706459687@nixpkgs.nixlore.dev>
In-Reply-To: <332848.patch.fde7c3afb37e@nixpkgs.nixlore.dev>
References: <332848@nixpkgs.nixlore.dev> <332848.patch.fde7c3afb37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332848#discussion_r1706459687
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -23,31 +23,13 @@ callPackage ./generic.nix args {
> [...]
> +  # rev = "";
> 
>    isUnstable = true;
>    tests = [
>      nixosTests.zfs.unstable
>    ];
> 
> -  # 6.10 patches approved+merged to the default branch, not in staging yet

I checked & these patches do appear in the changelog as merged 👍‍
