From: "VoidNoi" <VoidNoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Sat, 28 Jun 2025 10:11:55 +0000
Message-ID: <407778.rc2173193829@nixpkgs.nixlore.dev>
In-Reply-To: <407778.rc2173190830@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.rc2173190830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2173193829
X-GitHub-Login: VoidNoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        (fetchpatch2 {
> +          url = urlFor "0002-pixart2svg-no-style";
> +          hash = "sha256-4Puh00Tuuf7oxxqQQ1yRd9Hy51ZkgnjMJ23aoHuMdE8=";
> +        })
> +        (fetchpatch2 {
> +          url = urlFor "0003-pixart2svg-imageio-deprecation-warning";
> +          hash = "sha256-Exm9klFG2cteElHJOoYTLYVOGliR+btqC0q6Xq+q33A=";
> +        })

Oh, I removed it because it seemed to work fine without it and I guessed it was only needed when it was together with the other derivation. I'll add it back and update the hashes.
