From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Fri, 01 Dec 2023 17:48:48 +0000
Message-ID: <271480.c1836532934@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1836532934
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neovim provides a flake, why don't just `nix run 'github:neovim/neovim/v0.8.2?dir=contrib'`? 

You can replace `v0.8.2` with any tag/branch/commit you want
