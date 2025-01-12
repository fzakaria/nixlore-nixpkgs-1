From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Sun, 12 Jan 2025 05:30:20 +0000
Message-ID: <373090.rc1912371082@nixpkgs.nixlore.dev>
In-Reply-To: <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1912371082
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -0,0 +1,107 @@
> [...]
> +
> +### Specificities for some plugins {#neovim-plugin-specificities}
> +#### Treesitter {#neovim-plugin-treesitter}
> +
> +By default `nvim-treesitter` encourages you to download, compile and install
> +the required Treesitter grammars at run time with `:TSInstall`. This works
> +poorly on NixOS.  Instead, to install the `nvim-treesitter` plugins with a set
> +of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:

```suggestion
of precompiled grammars, you can use the `nvim-treesitter.withPlugins` function:
```
