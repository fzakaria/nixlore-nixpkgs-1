From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 06 Jun 2025 00:48:03 +0000
Message-ID: <408414.c2947385339@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2947385339
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a script that automates the re-write from the old JSON definitions to what's included in this PR so rework to update is minimal

That makes me happy. I just submitted a PR today that does a whole bunch of updates (`tree-sitter` itself, grammars, a couple of `python3Packages`). I was afraid that, since our branches obviously conflict, your work might go to waste. But this way, should my PR or that testing PR get merged first, you could just rebase onto latest staging and run your script so that nothing is lost, correct?

Also, with 3 big `tree-sitter` refactoring PRs that I'm aware of, you might want to change your title, like "tree-sitter: refactor the way grammars are defined" or some title with "API" in it, so that it is more clear what kind of refactoring this is.
