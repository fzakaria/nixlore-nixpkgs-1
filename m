From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 05 Oct 2025 13:22:40 +0000
Message-ID: <371092.rc2404483634@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401134474@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401134474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2404483634
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      # These are the only platforms supported by both mlibc and nixpkgs
> +      "aarch64-linux"
> +      "i686-linux"
> +      "loongarch64-linux"
> +      "m68k-linux"
> +      "riscv64-linux"
> +      "x86_64-linux"
> +    ];

It supports more than linux, what it supports is not supported by Nix yet (I plan on working on Managarm support next).
