From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars.tree-sitter-norg-meta: init
Date: Thu, 30 Nov 2023 12:50:06 +0000
Message-ID: <270304.c1833726548@nixpkgs.nixlore.dev>
In-Reply-To: <270304@nixpkgs.nixlore.dev>
References: <270304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270304#issuecomment-1833726548
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while working on related projects I foudn out that norg was removed from nvim-treesitter too https://github.com/nvim-treesitter/nvim-treesitter/commit/e33fad3b0372b7c357db92e979891a7162733bc4 because their grammar build was too specific. It might get back into it again as the grammar is being rewritten with a more common build. 
Anyway merging this as it shouldn't be too annoying, it just ignores a new grammar.
