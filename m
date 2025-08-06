From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:15:42 +0000
Message-ID: <380691.rc2258054664@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258054664
X-GitHub-Login: MattSturgeon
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

This seems to be an unrelated formatting change for the docs.

1. If you want to reformat docs, that should be its own PR. Having this diff here makes it much more difficult to find the _actual_ changes when reviewing.
2. Nixpkgs prefers [One sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line), not wrapping at a line-length.

Same applies elsewhere in docs.

Perhaps you ran a format-on-save tool that's incompatible with nixpkgs' formatting guidelines?
