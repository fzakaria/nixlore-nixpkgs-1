From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Sun, 13 Oct 2024 12:22:56 +0000
Message-ID: <348105.r2364907247@nixpkgs.nixlore.dev>
In-Reply-To: <348105@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#pullrequestreview-2364907247
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first contribution!

The tooling around vim is a bit rough for adding new plugins without updating others. To avoid merge conflicts with other PRs, can you please remove unrelated package updates? By this I mean remove all `vim/plugins/nvim-treesitter/generated.nix` changes and `vim/plugins/generated.nix` changes except the addition of `blink-cmp`.

Please rename the title to `vimPlugins.blink-cmp: init at 2024-10-11`.

Feel free to ask for help if you're stuck.
