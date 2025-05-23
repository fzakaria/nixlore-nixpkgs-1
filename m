From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 23 May 2025 16:33:27 +0000
Message-ID: <408414.c2905047707@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2905047707
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if you're aware of https://github.com/NixOS/nixpkgs/pull/394870, I'd also like to introduce WASM as a target, especially since we wouldn't have to build system-specific files for something that should be simple.
My PR doesn't change how nixpkgs builds grammars yet, I just found this one while looking for tree-sitter PRs.
