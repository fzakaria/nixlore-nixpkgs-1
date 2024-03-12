From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-kde: Do not patch install script, and add modified Lightly theme
Date: Tue, 12 Mar 2024 13:47:07 +0000
Message-ID: <294507.rc1521497007@nixpkgs.nixlore.dev>
In-Reply-To: <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev> <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507#discussion_r1521497007
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -2,23 +2,54 @@
> [...]
> +, writeShellApplication
> +, lightly-plasma
> +, gnutar
> +, unzip
> +, flavour ? "frappe"
> +, accent ? "blue"
> +, winDecStyle ? "modern"
> +, withLightly ? true

It's been decided upstream that Lightly wouldn't be bundled by default with Catppuccin KDE. I think it is still valuable to keep this option, but set to false by default and maybe introduced in another PR
