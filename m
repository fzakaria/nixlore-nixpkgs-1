From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.yanky-nvim: init at 2023-11-27, vimPlugins.startup-nvim: init at 2023-11-02
Date: Wed, 13 Dec 2023 14:02:49 +0000
Message-ID: <273636.c1853976766@nixpkgs.nixlore.dev>
In-Reply-To: <273636@nixpkgs.nixlore.dev>
References: <273636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273636#issuecomment-1853976766
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's not clear to me how startup.nvim differs from dashboard-nvim. The author insists it depends on plenary though, can you add the dependency in overrides.nix please ? 
Since you are this involved in the neovim ecosystem, you must have noticed some neovim plugins are packaged from their rockspecs to handle their dependencies. 
If you like the approach, you might want to contribute rockspecs to the plugins. 
Note: There is a package manager still WIP that handles neovim plugin dependencies https://github.com/nvim-neorocks/rocks.nvim/
