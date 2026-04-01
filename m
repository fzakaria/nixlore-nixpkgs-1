From: "MadeInShineA" <MadeInShineA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Wed, 01 Apr 2026 22:28:02 +0000
Message-ID: <309662.c4173333509@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-4173333509
X-GitHub-Login: MadeInShineA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yatesco just read the thread. I've posted a config that worked both before and after that PR if you have a flake.nix for your project that provides rust-analyzer. (essentially by running `nix develop` as part of the r-a command)

Which thread are speaking about ? 

I also have the issue that starting zed from inside my direnv nix shell works fine, but opening the zed editor itself and have it itself open the workspace doesn't give it access to my nix shell lsps
