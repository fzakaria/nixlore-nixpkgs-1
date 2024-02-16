From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tritty: init at 1.0+12
Date: Fri, 16 Feb 2024 03:50:58 +0000
Message-ID: <289098.rc1491927240@nixpkgs.nixlore.dev>
In-Reply-To: <289098.patch.31da8a785e9b@nixpkgs.nixlore.dev>
References: <289098@nixpkgs.nixlore.dev> <289098.patch.31da8a785e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289098#discussion_r1491927240
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tritty/package.nix b/pkgs/by-name/tr/tritty/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      tritty ("trickle tty") spawns an interactive subterminal with very low throughput. It simulates the experience of using a terminal over a slow connection.
> +
> +      This is useful for testing the robustness and efficiency of terminal applications. It can uncover problems such as excessive redraws of progress bars, or other inefficient use of the terminal.
> +
> +      Note that upstream names the package "trickle", but that name was already taken by another package in Nixpkgs.
> +    '';
> +    # Arguably upstream would pick trickle as the main program, but we can't name it that; see longDescription.
> +    # So we pick tritty as the main program instead, for a consistent experience.

Out of curiosity: If this package were to use `trickle` as the `mainProgram` would this create a collision if this package the the `tricke` package are installed together?

Would `trickle-tty` (or a variation thereof) be a more suitable name for this package?
