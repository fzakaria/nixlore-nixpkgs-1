From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Fri, 28 Jun 2024 17:41:01 +0000
Message-ID: <322537.c2197383942@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2197383942
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use a pre-commit hook that only formats files that were changed

That's kinda non-trivial to me, and you need to retrieve file list from `git log` on an unknown number of commits. Would be good to have an example (maybe in README) for copy-paste.

Also I opened https://github.com/NixOS/nixfmt/issues/211 for tracking this.
