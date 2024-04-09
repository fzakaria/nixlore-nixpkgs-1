From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Tue, 09 Apr 2024 11:52:49 +0000
Message-ID: <291678.c2044932554@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-2044932554
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closing this to avoid it being inadventertly merged
nvim-treesitter will stop overriding the default queries in the near future and as nvim-treesitter utilities have been upstreamed, plugins will rely less on it anyway, see for instance https://github.com/nvim-orgmode/orgmode/issues/567
So long term the problem should disappear. 
Short term the solutions are mentioned here and in the linked issues, what we could do instead (and we should probably) is improve the documentation around neovim+treesitter in nixpkgs. PRs welcome.
