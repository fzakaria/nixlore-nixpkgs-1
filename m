From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Mon, 16 Dec 2024 14:04:22 +0000
Message-ID: <351002.rc1886874514@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1876526400@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1876526400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1886874514
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -92,6 +103,46 @@ in
> [...]
> +          Zswap is designed to intercept pages destined to be swapped and try
> +          to keep them in memory in compressed form. This only makes sense
> +          when you are using a block device as swap, no zram as swap.
> +
> +          This option when enabled, adds the `zswap.enabled=0` kernel
> +          parameter when you also enable the zramSwap module.
> +
> +          Defaults to `true`.

The option search already shows the default value of options.
