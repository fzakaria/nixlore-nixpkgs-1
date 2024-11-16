From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 17:38:12 +0000
Message-ID: <355680.c2480679420@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2480679420
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familar with how lazy.nvim works, does it work if you put `vimPlugins.nvim-treesitter.withAllGrammars.dependencies` in `lazyPkgs.all.start` alongside the regular `nvim-treesitter`? If not, could you try using `vimPlugins.extend` to override the `nvim-treesitter` in `vimPlugins`?
