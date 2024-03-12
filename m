From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-kde: Do not patch install script, and add modified Lightly theme
Date: Tue, 12 Mar 2024 13:52:23 +0000
Message-ID: <294507.rc1521505370@nixpkgs.nixlore.dev>
In-Reply-To: <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev> <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507#discussion_r1521505370
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -2,23 +2,54 @@
> [...]
>  let
> -  validFlavours = [ "mocha" "macchiato" "frappe" "latte" ];
> -  validAccents = [ "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender" ];
> -  validWinDecStyles = [ "modern" "classic" ];
> +  # The ordering of these options is important; they must match the indicies in
> +  # the installation script.
> +  #
> +  # https://github.com/catppuccin/kde/blob/main/install.sh

Permalink?
