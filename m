From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Mon, 10 Feb 2025 09:44:04 +0000
Message-ID: <375083.rc1948729019@nixpkgs.nixlore.dev>
In-Reply-To: <375083.patch.efce9a3252f4@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev> <375083.patch.efce9a3252f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#discussion_r1948729019
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -1,20 +1,24 @@
> [...]
> -, testers
> -, pkgs
> +{
> +  vimUtils,
> +  writeText,
> +  neovim,
> +  vimPlugins,
> +  neovimUtils,

Please move formatting changes to a separate commit
