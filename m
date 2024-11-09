From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sat, 09 Nov 2024 12:52:24 +0000
Message-ID: <352277.r2425302020@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#pullrequestreview-2425302020
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looked into some failures, so here are edge-cases to handle I found:

- ~~No `init.lua`, let's try to require all files that are in `lua/` without `stop_on_first_success` (see `adwaita-nvim`)~~
- ~~File is `plugin/*.lua` instead of `lua/*.lua` (see `ai-vim`)~~
- (will continue)

I looked over some of the failures and added missing dependencies, see my progress [here](https://github.com/PerchunPak/nixpkgs/tree/neovimRequireCheck).
