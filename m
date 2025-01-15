From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.typr: init at 2025-01-15
Date: Wed, 15 Jan 2025 15:41:58 +0000
Message-ID: <374072.rc1916879929@nixpkgs.nixlore.dev>
In-Reply-To: <374072.patch.893bf11bdfbc@nixpkgs.nixlore.dev>
References: <374072@nixpkgs.nixlore.dev> <374072.patch.893bf11bdfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374072#discussion_r1916879929
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1103,6 +1103,7 @@ https://github.com/folke/twilight.nvim/,,
>  https://github.com/pmizio/typescript-tools.nvim/,,
>  https://github.com/leafgarland/typescript-vim/,,
>  https://github.com/jose-elias-alvarez/typescript.nvim/,,
> +https://github.com/nvzone/typr/,HEAD,

Looks like we prefix nvzone plugins with `nvzone-`

https://github.com/NixOS/nixpkgs/blob/2326fc0dadb0b74131a26981a7f74d9f1cd1914d/pkgs/applications/editors/vim/plugins/vim-plugin-names#L841-L843
