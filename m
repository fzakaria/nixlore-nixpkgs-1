From: "tirimia" <tirimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Sat, 30 Dec 2023 16:16:32 +0000
Message-ID: <271480.c1872557850@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1872557850
X-GitHub-Login: tirimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hubro I just built [this](https://github.com/tirimia/neovim-nix) flake that should cover your use case, let me know what you think 😸 

Version managers are not very "nix" imo so adding it to `nixpkgs` would be a bit of an anti-pattern. If the flake is good enough to replace `bob` for nix users, then I propose we close this issue.

@teto @jlesquembre, what do you think ?
