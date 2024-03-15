From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Fri, 15 Mar 2024 21:29:24 +0000
Message-ID: <291678.c2000463513@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-2000463513
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neovim bundles other versions than defined in nixpkgs, see:
https://github.com/neovim/neovim/blob/102a72a21e2b5177516d2d3c44bd464e9b363bb9/cmake.deps/deps.txt#L44

This list has been update upstream, but not in nixpkgs. Our approach is error prone and obviously difficult to maintain.

If you look at the list, you will many more packages, that are pinned, but not on our side. Thus choosing only some tree-sitter parsers are a random choice.
