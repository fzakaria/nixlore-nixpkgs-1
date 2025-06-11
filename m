From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Wed, 11 Jun 2025 14:12:17 +0000
Message-ID: <412169.c2963003357@nixpkgs.nixlore.dev>
In-Reply-To: <412169@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#issuecomment-2963003357
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an added note to @kimburgess' comment: NeoVim (or rather `nvim-treesitter`) used to use Nixpkgs' grammars, and kept running into issues with breaking changes not being appiled in lockstep between `nvim-treesitter` and our packaged grammars. We now use the same set of grammars as `nvim-treesitter`, making use of its lockfile to fetch the expected versions.

I can predict very similar issues with Helix.
