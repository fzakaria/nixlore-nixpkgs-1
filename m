From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.multicursor-nvim: init at 2025-05-29
Date: Mon, 23 Jun 2025 06:20:47 +0000
Message-ID: <419125.rc2160801139@nixpkgs.nixlore.dev>
In-Reply-To: <419125.rc2160747916@nixpkgs.nixlore.dev>
References: <419125@nixpkgs.nixlore.dev> <419125.rc2160747916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419125#discussion_r2160801139
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -662,6 +662,7 @@ https://github.com/loctvl842/monokai-pro.nvim/,HEAD,
>  https://github.com/leafo/moonscript-vim/,HEAD,
>  https://github.com/yegappan/mru/,,
>  https://github.com/jake-stewart/multicursor.nvim/,HEAD,
> +https://github.com/jake-stewart/multicursor.nvim/,HEAD,

Yeah, the update script doesn't check if plugin already exists
