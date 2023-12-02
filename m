From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Sat, 02 Dec 2023 11:55:08 +0000
Message-ID: <271480.c1837130476@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1837130476
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the flake lock isn't being kept up to date then this doesn't sound like an ideal solution anyway.

the flake is best effort so that neovim contributors not using nix (>98%) are not held up by this. There are enough users of the flake though to find the working versions. I am not sure bob will work better on nixos ? If it's just to report bugs, you could compile locally via `nix develop 'github:neovim/neovim?dir=contrib'`. 
Alternatively there is an appimage I think that is better supported by neovim contributors.
