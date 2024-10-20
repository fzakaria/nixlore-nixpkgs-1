From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epic: 2.0.1 -> 3.0
Date: Sun, 20 Oct 2024 15:51:15 +0000
Message-ID: <349535.rc1807876960@nixpkgs.nixlore.dev>
In-Reply-To: <349535.patch.23142ecd11ac@nixpkgs.nixlore.dev>
References: <349535@nixpkgs.nixlore.dev> <349535.patch.23142ecd11ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349535#discussion_r1807876960
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic5/package.nix b/pkgs/by-name/ep/epic5/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ruby,
> +  fetchurl,
> +  openssl,
> +  ncurses,
> +  libiconv,
> +  tcl,
> +  coreutils,
> +  fetchpatch,

These two are now unused, could you remove them?
