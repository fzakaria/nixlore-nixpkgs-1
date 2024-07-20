From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sat, 20 Jul 2024 09:51:01 +0000
Message-ID: <319576.r2189878532@nixpkgs.nixlore.dev>
In-Reply-To: <319576@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#pullrequestreview-2189878532
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks quite good.
However, you now exhaustively define the plugin in `overrides.nix`.
Hence, you can completely get rid of the snippets in `vim-plugin-names` and `generated.nix`.
Also, wasn't it possible to use `buildRustPackage` in a `let`-`in` block for the rust dependency ?
