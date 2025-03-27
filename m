From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 09:16:35 +0000
Message-ID: <393287.rc2016032747@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013944792@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013944792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016032747
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -146,6 +156,61 @@ in
> [...]
> +        "path"
> +      ]
> +      [
> +        "virtualisation"
> +        "xen"
> +        "efiBoot"
> +        "path"
> +      ]

Done, I agree that's much nicer.
