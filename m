From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua51Packages.rocks-nvim: init at 2.7.3-1
Date: Mon, 05 Feb 2024 19:55:24 +0000
Message-ID: <286548.c1927987333@nixpkgs.nixlore.dev>
In-Reply-To: <286548@nixpkgs.nixlore.dev>
References: <286548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286548#issuecomment-1927987333
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and it finally passed ! 
```
16 packages built:
lua51Packages.fidget-nvim lua51Packages.nvim-nio lua51Packages.rocks-nvim lua52Packages.fidget-nvim lua52Packages.nvim-nio lua52Packages.rocks-nvim lua53Packages.fidget-nvim lua53Packages.nvim-nio lua53Packages.rocks-nvim lua54Packages.fidget-nvim lua54Packages.nvim-nio lua54Packages.rocks-nvim luajitPackages.fidget-nvim luajitPackages.nvim-nio luajitPackages.rocks-nvim vimPlugins.fidget-nvim

$ /etc/profiles/per-user/teto/bin/nom-shell /home/teto/.cache/nixpkgs-review/rev-86af9d1ce807cfac566950a31cc8b525cdf08075-1/shell.nix --nix-path nixpkgs=/home/teto/.cache/nixpkgs-review/rev-86af9d1ce807cfac566950a31cc8b525cdf08075-1/nixpkgs nixpkgs-overlays=/tmp/tmp769x8nkv

.cache/nixpkgs-review/rev-86af9d1ce807cfac566950a31cc8b525cdf08075-1 via ❄️  IMPURE (review-shell) 
➜ nixpkgs-review post-result
PR environment variable not set. Are you in a nixpkgs-review nix-shell?
```
