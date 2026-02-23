From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.helix
Date: Mon, 23 Feb 2026 08:55:47 +0000
Message-ID: <384662.c3943455740@nixpkgs.nixlore.dev>
In-Reply-To: <384662@nixpkgs.nixlore.dev>
References: <384662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384662#issuecomment-3943455740
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be an issue anymore, just tried `nix build .#pkgsCross.aarch64-multiplatform.helix`, copying the closure to an `aarch64-linux` machine an it works. Running it on my `x86_64-linux` machine with `binfmt` works but I don't get the syntax highlighting (something goes wrong linking the cross-built tree-sitter grammars I guess).
