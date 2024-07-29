From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 23:30:04 +0000
Message-ID: <330917.rc1696086448@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1696086448
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,222 @@
> [...]
> +      TRANSPARENT_HUGEPAGE_ALWAYS = lib.mkOverride 60 yes;
> +
> +      USER_NS = yes;
> +
> +      # Modules
> +      I2C_NCT6775 = module;
> +      NTSYNC = module;
> +      V4L2_LOOPBACK = module;

Per https://github.com/NixOS/nixpkgs/blob/38ffd739cf6181c4ab1bed5789cf5a75c53c4148/pkgs/top-level/linux-kernels.nix#L404 is this compiled anyway?
