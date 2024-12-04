From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:20:32 +0000
Message-ID: <361573.rc1868625655@nixpkgs.nixlore.dev>
In-Reply-To: <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1868625655
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -227,10 +227,26 @@ in
> [...]
> +
> +        Please see the evaluation warning of the ZFS package when using it in
> +        such a configuration for more information. If you have never seen such a
> +        warning, this option very likely doesn't apply to you.
> +
> +        :::{.warning}
> +        This is explicitly *unsupported*. Do not create issues regarding ZFS
> +        kernel support if you have enabled this option.

[Related discussion](https://github.com/NixOS/nixpkgs/pull/361573/commits/1f04cdc8d754c5b31889598fa2c916778922c4bd#r1868472005).
