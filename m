From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lazydev-nvim: init at 2024-06-09
Date: Tue, 18 Jun 2024 10:22:01 +0000
Message-ID: <317949.rc1644215506@nixpkgs.nixlore.dev>
In-Reply-To: <317949.rc1639440358@nixpkgs.nixlore.dev>
References: <317949@nixpkgs.nixlore.dev> <317949.rc1639440358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317949#discussion_r1644215506
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -5290,6 +5290,18 @@ final: prev:
>      meta.homepage = "https://github.com/folke/lazy.nvim/";
>    };
>  
> +  lazydev-nvim = buildVimPlugin {
> +    pname = "lazydev.nvim";

Ah, we should keep lazydev.nvim. It should match the repo name. I'll fix that.
