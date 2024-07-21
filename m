From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sun, 21 Jul 2024 17:15:00 +0000
Message-ID: <319576.rc1685780248@nixpkgs.nixlore.dev>
In-Reply-To: <319576.rc1685764969@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev> <319576.rc1685764969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#discussion_r1685780248
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -545,6 +545,58 @@
> [...]
> +        pname = "cord.nvim-rust";
> +        inherit version src;
> +
> +        cargoSha256 = "sha256-6FYf4pHEPxvhKHHPmkjQ40zPxaiypnpDxF8kNH+h+tg=";
> +
> +        buildPhase = ''
> +          cargo build --release --lib
> +        '';

Done, I had no idea about cargoBuildFlags.
