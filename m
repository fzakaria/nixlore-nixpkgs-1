From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 12:50:41 +0000
Message-ID: <319325.c2167965274@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2167965274
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: actually, I do have 1 nitpick. In the wrapper.nix file we should maybe guard the search with an if check like the following in cae someone is using an old neovim version but the new wrapper or something due to using the module from unstable but the neovim from stable or something

Do you have an exemple in mind where there would be *breakage* ?  the API doesn't change soi I have trouble envisioning one,the hook should do nothing if file/folder doesn't work. Anyway nixos-unstable doesn't need to work with 24.05 code.

Wish the best recovery to mister rocks.nvim ;)
