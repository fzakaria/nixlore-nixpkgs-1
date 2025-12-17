From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-purescript: init
Date: Wed, 17 Dec 2025 18:04:12 +0000
Message-ID: <394377.c3666542762@nixpkgs.nixlore.dev>
In-Reply-To: <394377@nixpkgs.nixlore.dev>
References: <394377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394377#issuecomment-3666542762
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually maybe we should just have top level treesitter grammars and have nvim-treesitter just override the src, it would make more sense like that.

Should we make a tracking issue for discussion on that note? I see this was also brought up at https://github.com/NixOS/nixpkgs/pull/433440#issuecomment-3632929702:

> there are even more than that, as it's per editor (editor wants a specific version of the grammar that matches their treesitter queries and so on). But I think we should define editor's specific grammar as overrides of the top-level one so this PR is a step in that direction. Merging ty.

---

@3JlOy-PYCCKUi apologies for the delay, a new way of adding grammars has been added along with new documentation. Would you like to try rebasing and using https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/parsing/tree-sitter/grammars/README.md?
