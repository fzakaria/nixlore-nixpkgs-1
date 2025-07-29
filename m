From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Tue, 29 Jul 2025 09:34:36 +0000
Message-ID: <363388.rc2239158826@nixpkgs.nixlore.dev>
In-Reply-To: <363388.patch.10f0e40444ea@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.patch.10f0e40444ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r2239158826
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen/dom0.nix b/nixos/modules/virtualisation/xen/dom0.nix
> @@ -0,0 +1,363 @@
> [...]
> +      (isYes "XEN_GNTDEV")
> +      (isYes "XEN_BACKEND")
> +      (isModule "XEN_NETDEV_BACKEND")
> +      (isModule "XEN_BLKDEV_BACKEND")
> +      (isModule "XEN_PCIDEV_BACKEND")
> +      (isYes "XEN_BALLOON")
> +      (isYes "XEN_SCRUB_PAGES")
> +    ];

`map` possible here?
