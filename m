From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.tree-sitter_0_21: remove from propagated dependencies
Date: Wed, 07 Aug 2024 06:03:03 +0000
Message-ID: <332747.c2272682577@nixpkgs.nixlore.dev>
In-Reply-To: <332747@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747#issuecomment-2272682577
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes look good overall, I wonder how come so many packages got dependent on `tree-sitter_0_21`...

I take these words back... I iterated once more the commits and I do understand why these packages dependent on `tree-sitter_0_21` - the comments explained this.

I would approve a PR that would change only `python31{1,2}Packages.textual`, because that is the only package that has mixed `tree-sitter` versions in it's dependencies.
