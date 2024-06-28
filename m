From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Fri, 28 Jun 2024 20:59:34 +0000
Message-ID: <322537.c2197652271@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2197652271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's kinda non-trivial to me, and you need to retrieve file list from `git log` on an unknown number of commits. Would be good to have an example (maybe in README) for copy-paste.

Since it's the pre-commit hook, we only have to worry about the single commit that is being made, so I don't think it will be bad, but I'll see it when I try :laughing:. And we can use a `shellHook` automatically pre-commit hooks upon entering the shell, e.g. https://github.com/cachix/git-hooks.nix also works in that way.
