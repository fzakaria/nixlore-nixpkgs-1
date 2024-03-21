From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 23.07 -> 23.11
Date: Thu, 21 Mar 2024 18:35:42 +0000
Message-ID: <297787.rc1534447489@nixpkgs.nixlore.dev>
In-Reply-To: <297787.patch.aa4ecea0ee76@nixpkgs.nixlore.dev>
References: <297787@nixpkgs.nixlore.dev> <297787.patch.aa4ecea0ee76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297787#discussion_r1534447489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk-kmods/default.nix b/pkgs/os-specific/linux/dpdk-kmods/default.nix
> @@ -2,20 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "dpdk-kmods";
> -  version = "2022-08-29";
> +  version = "2023-02-05";

Also it's not this issue is not introduced by this PR.
Could you add `broken = kernel.isHardened` to meta? Than we no longer need to test the build for this kernel. Thanks!
