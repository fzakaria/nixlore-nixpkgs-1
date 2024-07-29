From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 07:53:08 +0000
Message-ID: <330473.rc1694761238@nixpkgs.nixlore.dev>
In-Reply-To: <330473.patch.37014e4ccf57@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.patch.37014e4ccf57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1694761238
X-GitHub-Login: Rutherther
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

I am not sure the description is super important. But maybe it would be good to update it. This is not true anymore. From the readme:
> Given the Wayland architecture, dwl has to implement features from dwm and the xorg-server. Because of this, it is impossible to maintain the original project goal of 2000 SLOC and have a reasonably complete compositor with features comparable to dwm. However, this does not mean that the code will grow indiscriminately. We will try to keep the code as small as possible.
