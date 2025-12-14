From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sun, 14 Dec 2025 19:28:16 +0000
Message-ID: <408414.c3651873207@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3651873207
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a strong argument for supporting multiple grammars for a single language?
> 
> I don't think so, AFAIK most grammars live under `tree-sitter` or `tree-sitter-grammars` anyways on github. So the rule of thumb is that the grammars are first-class. I can't even think of a reason why someone would want to create their own version of, say, `tree-sitter-markdown`, that differs enough so that it both (a) doesn't/can't get upstreamed in some way and (b) needs to be packaged in nixpkgs ...

A little foggy on if this is still relevant but I'd argue there is a strong argument for supporting multiple grammars for a single language. For example, I recently came across https://arborium.bearcove.eu/#rust which uses https://codeberg.org/grammar-orchard/tree-sitter-rust-orchard as the Rust grammar rather than the "official" https://github.com/tree-sitter/tree-sitter-rust. Can the current system handle a differently named grammar for the same language? In this case "tree-sitter-rust-orchard" but for the same "rust" language as "tree-sitter-rust"? Sorry if this not relevant any longer.
