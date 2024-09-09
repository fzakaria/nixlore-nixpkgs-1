From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Mon, 09 Sep 2024 21:42:48 +0000
Message-ID: <319233.c2339206588@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2339206588
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @PerchunPak, unfortunately, using `<nixpkgs@master>.vimPlugins.nvim-treesitter.withAllGrammars` as part of home-manager's `programs.neovim.plugins` does not resolve the issue.

I am currently on the move with limited time, so I will probably only get around to investigate properly and open an issue next week.
