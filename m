From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Elisp updates
Date: Thu, 16 Nov 2023 15:14:16 +0000
Message-ID: <267871.c1814651825@nixpkgs.nixlore.dev>
In-Reply-To: <267871@nixpkgs.nixlore.dev>
References: <267871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267871#issuecomment-1814651825
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove this "Merge branch 'NixOS:master' into master".
> 
> In pull requests we rebase instead.

My bad, fixed now.

I also took the liberty to add a bunch of missing grammars, as referenced by upstream `tree-sitter-langs` repo. The `tree-sitter` attribute build succeeds, but am still not fully sure this actually makes the new grammars available to Emacs, because `update-defaults` script still complains about the same grammars as missing after following instructions in `tree-sitter/default.nix`. Is there a way to quickly check/fix that?
