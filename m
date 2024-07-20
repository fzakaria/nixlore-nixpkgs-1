From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sat, 20 Jul 2024 14:28:35 +0000
Message-ID: <319576.c2241168820@nixpkgs.nixlore.dev>
In-Reply-To: <319576@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#issuecomment-2241168820
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks quite good. However, you now exhaustively define the plugin in `overrides.nix`. Hence, you can completely get rid of the snippets in `vim-plugin-names` and `generated.nix`. Also, wasn't it possible to use `buildRustPackage` in a `let`-`in` block for the rust dependency ?

Indeed, it makes more sense. The changes have been applied :+1:
