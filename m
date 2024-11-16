From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 16:54:54 +0000
Message-ID: <355680.c2480663864@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2480663864
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't reviewd the code but your premise looks odd:

> Today I added orgmode and it depends on nvim-treesitter with org grammar only. Then all other grammars disappeared because my nvim-treesitter is overrided.

orgmode doesn't depend on nvim-treesitter
 https://github.com/nvim-orgmode/orgmode/issues/217#issuecomment-2028909614
