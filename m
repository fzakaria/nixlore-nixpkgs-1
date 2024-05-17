From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Update bundled tree-sitter parsers
Date: Fri, 17 May 2024 08:39:58 +0000
Message-ID: <312312.c2117042206@nixpkgs.nixlore.dev>
In-Reply-To: <312312@nixpkgs.nixlore.dev>
References: <312312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312312#issuecomment-2117042206
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review doesn't tell the whole story here. The nix grammars seem to match neovim's. I've built it locally and I was able to open markdown/help files with `nvim -u NONE` just fine. It's a lot of rebuilds for master but since it's a fix, I'll merge.
