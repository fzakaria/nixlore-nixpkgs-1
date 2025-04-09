From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diagflow-nvim: init at 2025-03-04
Date: Wed, 09 Apr 2025 17:53:41 +0000
Message-ID: <397399.rc2035858225@nixpkgs.nixlore.dev>
In-Reply-To: <397399.rc2035616453@nixpkgs.nixlore.dev>
References: <397399@nixpkgs.nixlore.dev> <397399.rc2035616453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397399#discussion_r2035858225
X-GitHub-Login: Daru-san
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

Oh, thanks for pointing that out.
Does `vim-plugins-updater` auto format files?
I was unaware of that change.
