From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-purescript: init
Date: Sun, 07 Dec 2025 22:30:33 +0000
Message-ID: <394377.c3623607148@nixpkgs.nixlore.dev>
In-Reply-To: <394377@nixpkgs.nixlore.dev>
References: <394377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394377#issuecomment-3623607148
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is one version in vimPlugins.nvim-treesitter-parsers.purescript if that helps. Actually maybe we should just have top level treesitter grammars and have nvim-treesitter just override the src, it would make more sense like that.
