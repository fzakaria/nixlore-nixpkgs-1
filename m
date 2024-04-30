From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.triptych: init
Date: Tue, 30 Apr 2024 13:39:05 +0000
Message-ID: <307373.rc1584841494@nixpkgs.nixlore.dev>
In-Reply-To: <307373.patch.8626d6e461fb@nixpkgs.nixlore.dev>
References: <307373@nixpkgs.nixlore.dev> <307373.patch.8626d6e461fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307373#discussion_r1584841494
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -937,6 +937,7 @@ https://github.com/xiyaowong/transparent.nvim/,HEAD,
>  https://github.com/Wansmer/treesj/,main,
>  https://github.com/tremor-rs/tremor-vim/,,
>  https://github.com/cappyzawa/trim.nvim/,,
> +https://github.com/simonclean/triptych.nvim/,HEAD,

The URL added to `vim-plugin-names` contains a typo:

```suggestion
https://github.com/simonmclean/triptych.nvim/,HEAD,
```

Also, this PR does not update `generated.nix`, so it doesn't actually add the package to `nixpkgs`.
