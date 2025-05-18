From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 05:55:04 +0000
Message-ID: <405955.c2888790121@nixpkgs.nixlore.dev>
In-Reply-To: <405955@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#issuecomment-2888790121
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only difference in the plugin list (that I saw) was that `tree-sitter-norg` isn't in the `parsers` list... but I do remember us moving that to `luaPackages`. Should I remove it from this set?
