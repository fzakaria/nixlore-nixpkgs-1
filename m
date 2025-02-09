From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Sun, 09 Feb 2025 18:00:30 +0000
Message-ID: <375083.rc1948160404@nixpkgs.nixlore.dev>
In-Reply-To: <375083.rc1924528413@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev> <375083.rc1924528413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#discussion_r1948160404
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2776,6 +2776,20 @@ in
> [...]
> +
> +    #       "${luaInterpreter.pkgs.luarocks_bootstrap}/bin/luarocks"
> +    # should I add a luarocksConfig ?
> +    # ["rocks_trees"] = {
> +    #   {
> +    #     ["name"] = "rocks.nvim",
> +    #     ["root"] = "/home/teto/.local/share/nvim/rocks"
> +    #   },

cargoculted some of my config which doesn't seem relevant anymore. Anyhow I removed it
