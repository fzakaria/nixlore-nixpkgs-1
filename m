From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.0.0
Date: Wed, 10 Dec 2025 12:55:21 +0000
Message-ID: <354002.rc2606559862@nixpkgs.nixlore.dev>
In-Reply-To: <354002.rc1843846895@nixpkgs.nixlore.dev>
References: <354002@nixpkgs.nixlore.dev> <354002.rc1843846895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354002#discussion_r2606559862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -54,7 +68,22 @@ buildGoModule rec {
> [...]
> +      "armv7l-linux"
> +
> +      "powerpc64le-linux"
> +      "riscv64-linux"
> +      "s390x-linux"
> +
> +      "x86_64-freebsd"
> +    ];

Those are tier 3 or tier 4 platforms and for applications we really do not care much about them.
