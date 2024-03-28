From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-gleam: 20240304 -> 20240318
Date: Thu, 28 Mar 2024 23:13:28 +0000
Message-ID: <299744.c2026297943@nixpkgs.nixlore.dev>
In-Reply-To: <299744@nixpkgs.nixlore.dev>
References: <299744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299744#issuecomment-2026297943
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on `aarch64-darwin`, but I'm not sure how I can test it properly.

I tried to execute the parser, but that yields `zsh: exec format error: result/parser`. I tried `nix-shell .#tree-sitter` and then `tree-sitter parse`, but even when editing treesitter's config to point to the result's store path, I just get "No language found".
