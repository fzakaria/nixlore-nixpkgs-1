From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.headlines-nvim: add nvim-treesitter dependency
Date: Sat, 30 Mar 2024 12:33:39 +0000
Message-ID: <299752.c2028039618@nixpkgs.nixlore.dev>
In-Reply-To: <299752@nixpkgs.nixlore.dev>
References: <299752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299752#issuecomment-2028039618
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The website mentions it being dependent on nvim-treesitter but is that really the case ? on a quick skim, it seems to use vim.treesitter. If it's just to install grammars, might be best to just install grammars directly but since treesitter is such an annoying thing, we would pull an unstable grammar while the user uses stable neovim.
In this peculiar case I wonder if the best thing is not to just do nothing.
