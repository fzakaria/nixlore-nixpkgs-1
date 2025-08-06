From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:41:59 +0000
Message-ID: <380691.rc2258108189@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258054664@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258054664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258108189
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -33,55 +36,51 @@ vim-full.customize {
> [...]
>  for all supported options.
>  
>  
>  ## Managing plugins with Vim packages {#managing-plugins-with-vim-packages}
>  
> -To store your plugins in Vim packages (the native Vim plugin manager, see `:help packages`) the following example can be used:
> +To store your plugins in Vim packages (the native Vim plugin manager, see
> +`:help packages`) the following example can be used:

Markdown is always a pain in the ass to work with because of my auto formatting stuff, too..
