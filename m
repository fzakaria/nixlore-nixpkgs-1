From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: move non-github plugins to separate files
Date: Fri, 24 Jan 2025 14:01:45 +0000
Message-ID: <376366.rc1928723734@nixpkgs.nixlore.dev>
In-Reply-To: <376366.rc1928718829@nixpkgs.nixlore.dev>
References: <376366@nixpkgs.nixlore.dev> <376366.rc1928718829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376366#discussion_r1928723734
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -541,7 +536,7 @@ https://github.com/nvim-java/lua-async/,HEAD,
>  https://github.com/arkav/lualine-lsp-progress/,,
>  https://github.com/nvim-lualine/lualine.nvim/,,
>  https://github.com/l3mon4d3/luasnip/,,
> -https://github.com/evesdropper/luasnip-latex-snippets.nvim/,HEAD,
> +https://github.com/eavesdropper/luasnip-latex-snippets.nvim/,HEAD,

No that's my "fix typos on write" bullies me...
