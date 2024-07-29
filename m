From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 20:53:15 +0000
Message-ID: <330917.rc1695907129@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1695813927@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1695813927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695907129
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +      EFAULT_TCP_CONG = "bbr";
> +
> +      # Select THP
> +      TRANSPARENT_HUGEPAGE_MADVISE = null;
> +      TRANSPARENT_HUGEPAGE_ALWAYS = yes;
> +
> +      USER_NS = yes;
> +    };

Can these be enabled via overrides?
