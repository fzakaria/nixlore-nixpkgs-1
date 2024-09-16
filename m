From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tailwind-tools-nvim: init at 2024-09-15
Date: Mon, 16 Sep 2024 18:19:30 +0000
Message-ID: <342363.rc1761641214@nixpkgs.nixlore.dev>
In-Reply-To: <342363.patch.5f2fe084180e@nixpkgs.nixlore.dev>
References: <342363@nixpkgs.nixlore.dev> <342363.patch.5f2fe084180e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342363#discussion_r1761641214
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1,8 +1,11 @@
> [...]
> +  lib,
> +  buildVimPlugin,
> +  buildNeovimPlugin,
> +  fetchFromGitHub,
> +  fetchgit,
> +}: final: prev: {
>    BetterLua-vim = buildVimPlugin {
>      pname = "BetterLua.vim";

Discard those changes.
