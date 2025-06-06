From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 06 Jun 2025 01:24:56 +0000
Message-ID: <408414.c2947609375@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2947609375
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you could just rebase onto latest staging and run your script so that nothing is lost, correct?

Yes. I'm keen for this change to just re-arrange internals, not what's actually built. I'm very good at making horrendously trivial mistakes so wanted to minimise manual process in that.

> Also, with 3 big `tree-sitter` refactoring PRs that I'm aware of, you might want to change your title, like "tree-sitter: refactor the way grammars are defined" or some title with "API" in it, so that it is more clear what kind of refactoring this is.

Good call. Done.
