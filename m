From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 12:03:43 +0000
Message-ID: <330473.rc1695092894@nixpkgs.nixlore.dev>
In-Reply-To: <330473.rc1694761238@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.rc1694761238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1695092894
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      dwl is a compact, hackable compositor for Wayland based on wlroots. It is
> +      intended to fill the same space in the Wayland world that dwm does in X11,
> +      primarily in terms of philosophy, and secondarily in terms of
> +      functionality. Like dwm, dwl is:
> +
> +      - Easy to understand, hack on, and extend with patches
> +      - One C source file (or a very small number) configurable via config.h
> +      - Limited to 2000 SLOC to promote hackability

Noted.
Fixed.
