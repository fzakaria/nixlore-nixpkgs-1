From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Thu, 12 Jun 2025 23:07:54 +0000
Message-ID: <416236.rc2143797964@nixpkgs.nixlore.dev>
In-Reply-To: <416236.patch.06743bb459d2@nixpkgs.nixlore.dev>
References: <416236@nixpkgs.nixlore.dev> <416236.patch.06743bb459d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416236#discussion_r2143797964
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
> @@ -18,16 +14,20 @@ callPackage ./generic.nix args {
>    kernelCompatible = kernel: kernel.kernelOlder "6.13";

```suggestion
  kernelCompatible = kernel: kernel.kernelOlder "6.16";
```

https://github.com/openzfs/zfs/blob/zfs-2.2.8/META#L9
