From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Fri, 30 May 2025 12:38:52 +0000
Message-ID: <394294.rc2115853037@nixpkgs.nixlore.dev>
In-Reply-To: <394294.rc2114384662@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev> <394294.rc2114384662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#discussion_r2115853037
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -38,6 +38,34 @@ let
> [...]
> +    "powerpc-unknown-linux-gnu"
> +    "powerpc64-unknown-linux-gnu"
> +    "s390-unknown-linux-gnu"
> +    "sparc-unknown-linux-gnu"
> +    "vax-unknown-linux-gnu"
> +    "x86_64-unknown-linux-gnu"
> +    "xscale-unknown-linux-gnu"
> +  ];

Fixed.
