From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zfs=5Funstable:_2.2.6_=E2=86=92_2.3.0-rc2?=
Date: Thu, 17 Oct 2024 17:01:55 +0000
Message-ID: <348703.rc1805123173@nixpkgs.nixlore.dev>
In-Reply-To: <348703.patch.3ffbaf4de03f@nixpkgs.nixlore.dev>
References: <348703@nixpkgs.nixlore.dev> <348703.patch.3ffbaf4de03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348703#discussion_r1805123173
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -20,12 +20,12 @@ callPackage ./generic.nix args {
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.6";
> -  # rev = "";
> +  version = "2.3.0-rc2";
> +  rev = "zfs-2.3.0-rc2";

On line 17, `kernelCompatible = kernel: kernel.kernelOlder "6.11";` should be anything before 6.12 as 2.3.0-rc2 supports 6.11
