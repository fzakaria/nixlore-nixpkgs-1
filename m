From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Sat, 24 Aug 2024 17:26:04 +0000
Message-ID: <335998.rc1730046945@nixpkgs.nixlore.dev>
In-Reply-To: <335998.rc1730007045@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.rc1730007045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1730046945
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,131 @@
> [...]
> +      meta
> +      makeDesktopItem
> +      pkg-config
> +      rustPlatform
> +      openssl
> +      webkitgtk
> +      lib
> +      nix-update-script

Please remove any package available in `pkgs` from `callPackage`.
