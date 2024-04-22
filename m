From: "ChrisEPhifer" <ChrisEPhifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in `tree-sitter-rust-grammar` between `nixos-23.05` and `nixos-23.11`
Date: Mon, 22 Apr 2024 20:54:11 +0000
Message-ID: <306100.c2070935355@nixpkgs.nixlore.dev>
In-Reply-To: <306100@nixpkgs.nixlore.dev>
References: <306100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306100#issuecomment-2070935355
X-GitHub-Login: ChrisEPhifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I was able to use a newer version of `tree-sitter-grammars.tree-sitter-rust` using `overrideAttrs` in the 'real' environment that inspired this issue.
