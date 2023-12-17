From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nvim-client: remove
Date: Sun, 17 Dec 2023 13:34:34 +0000
Message-ID: <274865.rc1429161590@nixpkgs.nixlore.dev>
In-Reply-To: <274865.patch.0f0e7140d65c@nixpkgs.nixlore.dev>
References: <274865@nixpkgs.nixlore.dev> <274865.patch.0f0e7140d65c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274865#discussion_r1429161590
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/aliases.nix b/pkgs/development/lua-modules/aliases.nix
> @@ -42,4 +42,5 @@ mapAliases {
>    lpty = throw "lpy was removed because broken and unmaintained "; # added 2023-10-14
>    cyrussasl = throw "cyrussasl was removed because broken and unmaintained "; # added 2023-10-18
>    nlua-nvim = throw "nlua-nvim was removed, use neodev-nvim instead"; # added 2023-12-16
> +  nvim-client = throw "nvim-client was removed because broken and unmaintained"; # added 2023-12-17

I would rather mention "removed because part of neovim" as stated on https://github.com/neovim/lua-client
