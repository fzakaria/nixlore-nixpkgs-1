From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Wed, 03 Jan 2024 09:48:39 +0000
Message-ID: <271480.c1875095727@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1875095727
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Hubro yes, you can run `nix run 'github:nixos/nixpkgs?rev=fd04bea4cbf76f86f244b9e2549fca066db8ddff#neovim'` to run neovim from that revision, which looks good enough IMO. I dont know how bob works but I have my doubts on how it can be better than the `nix run ...` suggestion.

Bob works by downloading and extracting an appimage from the Neovim GitHub Releases page. The user experience win is that you can `bob use 0.9.4` or `bob use nightly`, and since it just downloads an appimage it's really fast.
