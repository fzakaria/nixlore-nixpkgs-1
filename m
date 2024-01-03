From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Wed, 03 Jan 2024 09:38:21 +0000
Message-ID: <271480.c1875082045@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1875082045
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't https://www.nixhub.io/packages/neovim serve this purpose ? it lists the nixpkgs revision for each version of neovim

Out of curiosity, what would the user experience of swapping between a bunch of Neovim versions be? For example to isolate in which version a bug was introduced?

I assume there's an invocation of `nix run ...` that can specify a specific nixpkgs version, that I would get from the nixhub link?
