From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Sun, 12 Jan 2025 21:12:43 +0000
Message-ID: <373090.rc1912538028@nixpkgs.nixlore.dev>
In-Reply-To: <373090.rc1912371327@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.rc1912371327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1912538028
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -0,0 +1,107 @@
> [...]
> +
> +To enable all grammars packaged in nixpkgs, use `pkgs.vimPlugins.nvim-treesitter.withAllGrammars`.
> +
> +
> +### Testing Neovim plugins {#testing-neovim-plugins}
> +
> +#### neovimRequireCheck {#testing-neovim-plugins-neovim-require-check}
> +`neovimRequireCheck` is a simple test which checks if Neovim can requires lua modules without errors. This is often enough to catch missing dependencies.

I prefer the "require" mention that makes it clearer for the initiated (which this subsection is for).
