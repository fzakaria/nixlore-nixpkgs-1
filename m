From: "arevno" <arevno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LunarVim: `nvim-treesitter` error
Date: Tue, 21 May 2024 15:26:42 +0000
Message-ID: <312971.c2122889180@nixpkgs.nixlore.dev>
In-Reply-To: <312971@nixpkgs.nixlore.dev>
References: <312971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312971#issuecomment-2122889180
X-GitHub-Login: arevno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Not a Nix User, found this issue by googling)

FWIW, this is also an issue with LunarVim in Arch, as of the most recent update.

Exact same error and stacktrace. Likely some change in lua or neovim upstream that both Nix and Arch picked up.
