From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 14 Sep 2025 23:08:02 +0000
Message-ID: <394668.rc2347631403@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2342560979@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2342560979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2347631403
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -95,3 +95,5 @@
>  - `neovim`: Added support for the `vim.o.exrc` option, the `VIMINIT` environment variable, and sourcing of `sysinit.vim`.
>  
>    See the neovim help page [`:help startup`](https://neovim.io/doc/user/starting.html#startup) for more information, as well as [the nixpkgs neovim wrapper documentation](#neovim-custom-configuration).
> +
> +- `cloudflare-ddns`: Added package cloudflare-ddns and module based on it.

I left only package there, so it makes sense for it to stay. But regarding modules, CONTRIBUTING.md says `If you removed packages or made some major NixOS changes, write about it in the next release notes`, I don't consider adding this module a "major change", so i believe it can be left out
