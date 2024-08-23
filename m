From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplify neovim plugin addition
Date: Fri, 23 Aug 2024 12:23:49 +0000
Message-ID: <335931.c2306983442@nixpkgs.nixlore.dev>
In-Reply-To: <335931@nixpkgs.nixlore.dev>
References: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931#issuecomment-2306983442
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak 

> How is building a Neovim plugin using buildVimPlugin different from building it with buildNeovimPlugin?

There are many Neovim plugins which exist as luarocks packages; which has the benefit that it's the plugins, not the users, who declare dependencies and build instructions.

`buildNeovimPlugin` lets you reuse the luarocks package, including its dependencies;
`buildVimPlugin` doesn't.
