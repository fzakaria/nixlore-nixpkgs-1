From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.render-markdown: rename to render-markdown.nvim
Date: Wed, 11 Sep 2024 11:41:31 +0000
Message-ID: <340286.rc1754195834@nixpkgs.nixlore.dev>
In-Reply-To: <340286.patch.cda53f643748@nixpkgs.nixlore.dev>
References: <340286@nixpkgs.nixlore.dev> <340286.patch.cda53f643748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340286#discussion_r1754195834
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17829,8 +17829,8 @@ final: prev:
>      meta.homepage = "https://github.com/shaunsingh/moonlight.nvim/";
>    };
>  
> -  render-markdown = buildVimPlugin {
> -    pname = "render-markdown";
> +  render-markdown.nvim = buildVimPlugin {
> +    pname = "render-markdown.nvim";

This should be `render-markdown-nvim` as this is what the update script would do.

Also, please add a deprecation to `deprecated.json`
