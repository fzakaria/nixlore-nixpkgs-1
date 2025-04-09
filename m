From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diagflow-nvim: init at 2025-03-04
Date: Wed, 09 Apr 2025 20:39:09 +0000
Message-ID: <397399.rc2036110258@nixpkgs.nixlore.dev>
In-Reply-To: <397399.rc2035616453@nixpkgs.nixlore.dev>
References: <397399@nixpkgs.nixlore.dev> <397399.rc2035616453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397399#discussion_r2036110258
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1,12 +1,8 @@
> [...]
> -  buildNeovimPlugin,
> -  fetchFromGitHub,
> -}:
> +{ lib, buildVimPlugin, buildNeovimPlugin, fetchFromGitHub }:
>  
> -final: prev: {
> +final: prev:
> +{

> > Does `vim-plugins-updater` auto format files?
> 
> Maybe you use an older version yes.

It needs to be updated to use nixfmt-rfc-style i think in generating the file.
