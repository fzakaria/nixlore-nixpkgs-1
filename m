From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplify neovim plugin addition
Date: Tue, 20 Aug 2024 09:19:42 +0000
Message-ID: <335931.c2298384131@nixpkgs.nixlore.dev>
In-Reply-To: <335931@nixpkgs.nixlore.dev>
References: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931#issuecomment-2298384131
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of a simple `neovim-plugin-names` file (or `neovim-luarocks-plugin-names`).
Since neovim plugins should all have the same constraints (lua version = 5.1 or luajit, ...), we could probably remove the nvim plugin entries in `luarocks-packages.csv`.
