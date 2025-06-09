From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Mon, 09 Jun 2025 08:30:17 +0000
Message-ID: <412169.r2909331350@nixpkgs.nixlore.dev>
In-Reply-To: <412169@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#pullrequestreview-2909331350
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth considering how to allow consumers to customize the set of tree-sitter grammars instead of hardcoding `tree-sitter.allGrammars`, so that users can easily package grammars outside of nixpkgs and use them in Helix without having to eg. define an overlay overriding `extraGrammars` in `tree-sitter`.
