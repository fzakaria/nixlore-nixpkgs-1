From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: move to 2.25
Date: Wed, 15 Jan 2025 17:04:06 +0000
Message-ID: <374094.rc1917036411@nixpkgs.nixlore.dev>
In-Reply-To: <374094.patch.1f683f192132@nixpkgs.nixlore.dev>
References: <374094@nixpkgs.nixlore.dev> <374094.patch.1f683f192132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374094#discussion_r1917036411
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nix-fallback-paths.nix b/nixos/modules/installer/tools/nix-fallback-paths.nix
> @@ -1,8 +1,8 @@
> [...]
> -  x86_64-darwin = "/nix/store/nc81g85wlkzqck5mxdfbnxscavg2xh09-nix-2.24.11";
> -  aarch64-darwin = "/nix/store/nqzxb4h7sbkk6876zx8yc88ahlgl5kkl-nix-2.24.11";
> +  x86_64-linux = "/nix/store/3x497rk44p5zpr2vbf155dqw5xfjri1a-nix-2.25.3";
> +  i686-linux = "/nix/store/z2k7nzwalwa69ghvrl3sd11z5gss91yn-nix-2.25.3";
> +  aarch64-linux = "/nix/store/0qqzr73nid1lk9k3myxkg25vgypaspyf-nix-2.25.3";
> +  riscv64-linux = "/nix/store/bshsqkqx3c0v3z8aiim01dr9n5r4yq0r-nix-riscv64-unknown-linux-gnu-2.25.3";
> +  x86_64-darwin = "/nix/store/9w9p3zawqd1wx3shyhribar3gzkxkyq6-nix-2.25.3";
> +  aarch64-darwin = "/nix/store/46p1z0w9ad605kky62dr53z4h24k2a5r-nix-2.25.3";

2.25.4 is out: https://github.com/NixOS/nix/releases/tag/2.25.4
