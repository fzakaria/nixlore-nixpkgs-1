From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Wed, 11 Jun 2025 14:56:42 +0000
Message-ID: <412169.c2963166117@nixpkgs.nixlore.dev>
In-Reply-To: <412169@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#issuecomment-2963166117
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Helix has its own queries so I see no reason to use the queries that are packaged with the tree-sitter grammars in nixpkgs. I would just like to use the parser shared libraries.

That's not what I am saying: since Helix has its own queries, written for _specific_ versions of a grammar, a breaking change in said grammar (e.g: renaming a node) would result in broken queries and errors.
