From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.render-markdown: rename to render-markdown.nvim
Date: Tue, 17 Sep 2024 15:24:59 +0000
Message-ID: <340286.rc1763450000@nixpkgs.nixlore.dev>
In-Reply-To: <340286.rc1762865982@nixpkgs.nixlore.dev>
References: <340286@nixpkgs.nixlore.dev> <340286.rc1762865982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340286#discussion_r1763450000
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17879,8 +17879,8 @@ final: prev:
>      meta.homepage = "https://github.com/shaunsingh/moonlight.nvim/";
>    };
>  
> -  render-markdown = buildVimPlugin {
> -    pname = "render-markdown";
> +  render-markdown-nvim = buildVimPlugin {
> +    pname = "render-markdown-nvim";

Fixed. :)
