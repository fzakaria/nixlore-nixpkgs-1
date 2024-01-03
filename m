From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Wed, 03 Jan 2024 09:41:46 +0000
Message-ID: <271480.c1875086757@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1875086757
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hubro yes, you can run `nix run 'github:nixos/nixpkgs?rev=fd04bea4cbf76f86f244b9e2549fca066db8ddff#neovim'` to run neovim from that revision, which looks good enough IMO. I dont know how bob works but I have my doubts on how it can be better than the `nix run ...` suggestion.
