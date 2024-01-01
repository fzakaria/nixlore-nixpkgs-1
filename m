From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the Lazy-Nix-Helper neovim plugin
Date: Mon, 01 Jan 2024 04:37:09 +0000
Message-ID: <277615.c1873149732@nixpkgs.nixlore.dev>
In-Reply-To: <277615@nixpkgs.nixlore.dev>
References: <277615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277615#issuecomment-1873149732
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for putting together your first nixpkgs PR. Adding the new package to the `vim-plugin-names` is a good start, but you'll want to also regenerate `generated.nix`. Depending on whether your plugin has other plugin dependencies (`lazy-nvim`, perhaps?) you may need to also add some code to `overrides.nix`.

Take a look at the vim-specific documentation here for starters: https://nixos.org/manual/nixpkgs/stable/#adding-new-plugins-to-nixpkgs.
