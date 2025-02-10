From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Mon, 10 Feb 2025 10:31:40 +0000
Message-ID: <375083.rc1948802657@nixpkgs.nixlore.dev>
In-Reply-To: <375083.rc1948729019@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev> <375083.rc1948729019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#discussion_r1948802657
X-GitHub-Login: teto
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

I didn't want to format it, I messed up :'( 
In a next PR I want to enable NVIM_APPNAME for all the tests so I'll probably format it there since the team likes that.
Or you can reopen https://github.com/NixOS/nixpkgs/pull/359401 as well since now it's enforced by CI.
