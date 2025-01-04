From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Sat, 04 Jan 2025 08:35:38 +0000
Message-ID: <370103.c2570760007@nixpkgs.nixlore.dev>
In-Reply-To: <370103@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#issuecomment-2570760007
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'd like to note that `tree-sitter-languages` [is broken](https://github.com/NixOS/nixpkgs/blob/76b11b7eab7f310ca98fea0ae8ad06163d79631e/pkgs/development/python-modules/tree-sitter-languages/default.nix#L62) with newer `tree-sitter` versions, which is not being installed here and the highlighting tests fail.

I don't know what the adverse effects on this are on the packages that depend on textual aside from possibly not having any code highlighting. The closest I got to finding a solution is [this discourse post](https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500/7?u=eljamm) which suggests to either package each language individually or re-create the bindings.
