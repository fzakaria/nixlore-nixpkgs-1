From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add tailwindcss-colorizer-cmp.nvim to vimPlugins
Date: Tue, 04 Jun 2024 16:55:31 +0000
Message-ID: <295901.rc1626335211@nixpkgs.nixlore.dev>
In-Reply-To: <295901.patch.b2502da5c402@nixpkgs.nixlore.dev>
References: <295901@nixpkgs.nixlore.dev> <295901.patch.b2502da5c402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295901#discussion_r1626335211
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -851,6 +851,7 @@ https://github.com/godlygeek/tabular/,,
>  https://github.com/AndrewRadev/tagalong.vim/,,
>  https://github.com/preservim/tagbar/,,
>  https://github.com/vim-scripts/taglist.vim/,,
> +https://github.com/roobert/tailwindcss-colorizer-cmp.nvim,,

```suggestion
https://github.com/roobert/tailwindcss-colorizer-cmp.nvim/,,
```
Small nit for consistency with `meta.homepage` and the other URLs.
