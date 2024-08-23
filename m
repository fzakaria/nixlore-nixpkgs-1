From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplify neovim plugin addition
Date: Fri, 23 Aug 2024 11:54:55 +0000
Message-ID: <335931.c2306937512@nixpkgs.nixlore.dev>
In-Reply-To: <335931@nixpkgs.nixlore.dev>
References: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931#issuecomment-2306937512
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is building a Neovim plugin using `buildVimPlugin` different from building it with `buildNeovimPlugin`?

> I wasn't aware that it was expected to update luarock-packages.csv when adding a neovim plugin.

@khaneliman, don't worry, there is a ton of Neovim plugins in `vim-plugin-names`
