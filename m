From: "suvash" <suvash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugin : Update vim plugin lsp-zero-nvim to use the repository default branch `v3.x`
Date: Tue, 07 Nov 2023 17:25:43 +0000
Message-ID: <266100.c1799287696@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100#issuecomment-1799287696
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by the author of this plugin [in a discussion](https://github.com/VonHeikemen/lsp-zero.nvim/issues/338#issuecomment-1794889513) in the plugin repository itself

> Whoever packages lsp-zero for nixpkgs should update the commit hash to something in the v3.x branch.

Another relevant discussion [link from the repository](https://github.com/VonHeikemen/lsp-zero.nvim/discussions/286)

I'm already using the `3.x` branch based input for my own flakes based environment.

I'm not fully aware of how nixpkgs vim plugin source changes are made, but I'm assuming given this information, somebody with better knowledge of nixpkgs vimPlugins can generate the full/correct patch properly.
