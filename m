From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Fri, 20 Jun 2025 07:15:12 +0000
Message-ID: <391520.c2990081857@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2990081857
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> completely agree not breaking things, even temporarilly, is important (in general).

I just wanted to stress that breaking even a single grammar is unacceptable 

> That appears to be isolated from whats happening here, particularly for users of to that withAllGrammars option.

Nope, `vimPlugins.nvim-treesitter-parsers` has rebuilds here
