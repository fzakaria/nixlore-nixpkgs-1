From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Sun, 01 Sep 2024 15:04:01 +0000
Message-ID: <332580.c2323382937@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2323382937
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5cbbd23d5de47e31a8db5351c89afb7e5197819c/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L33-L55

Also, in withPlugins and withAllGrammars, it only links the parser anyway
