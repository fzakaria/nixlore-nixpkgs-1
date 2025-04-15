From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Tue, 15 Apr 2025 09:49:55 +0000
Message-ID: <398813.rc2044134841@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2044119080@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2044119080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2044134841
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  jemalloc,
> +  sqlite,
> +  vulkan-loader,
> +  wayland,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "geph5";
> +  version = "0.2.43"; # 0.2.44 and above needs rust 2024.

> Rust 2024 (1.85) has been in `nixos-unstable` for a while, you can safely use it.

I'm still using NixOS 24.11, so I'm testing with it.
I'm not familiar with the NixOS release model, can I submit a new package for 24.11 now?
