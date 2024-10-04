From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-09-15 -> 2024-09-30
Date: Fri, 04 Oct 2024 12:40:40 +0000
Message-ID: <346404.c2393618222@nixpkgs.nixlore.dev>
In-Reply-To: <346404@nixpkgs.nixlore.dev>
References: <346404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346404#issuecomment-2393618222
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should depend on nvim-treesitter plugin [here](https://github.com/ttrei/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix#L159) - it is mentioned as required dependency in [README](https://github.com/yetone/avante.nvim/blob/0705234991d03170a72582085dc508600a03a779/README.md?plain=1#L42).
