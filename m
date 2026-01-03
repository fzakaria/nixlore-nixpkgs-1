From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Sat, 03 Jan 2026 21:08:24 +0000
Message-ID: <282927.c3707357966@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-3707357966
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not clear what are the advantages of withPlugins ? smaller rtp (runtimepath) for speedup?

It allows the grammars to be declaratively defined, and we don't have to rely on stuff like the `tree-sitter` and `node` binaries to install grammars at runtime. It also lets plugins specify dependencies on tree-sitter grammars.

The issue that @tmillr ran into sounds different from the original issue. The timeline of it seems close to #341442, and might be already fixed in #341079.
