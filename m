From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.earthly-vim: init at 2024-04-02
Date: Fri, 20 Sep 2024 16:34:59 +0000
Message-ID: <340732.rc1768900794@nixpkgs.nixlore.dev>
In-Reply-To: <340732.patch.727404bba32d@nixpkgs.nixlore.dev>
References: <340732@nixpkgs.nixlore.dev> <340732.patch.727404bba32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340732#discussion_r1768900794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -201,8 +201,8 @@ https://github.com/tjdevries/colorbuddy.nvim/,,
>  https://github.com/lilydjwg/colorizer/,,
>  https://github.com/Domeee/com.cloudedmountain.ide.neovim/,HEAD,
>  https://github.com/wincent/command-t/,,
> -https://github.com/numtostr/comment.nvim/,,
>  https://github.com/LudoPinelli/comment-box.nvim/,HEAD,
> +https://github.com/numtostr/comment.nvim/,,

Please, get rid of those unrelated changes.
I know that the script is responsible for this noise. We are planning to take care of that (thanks to @PerchunPak's efforts).
