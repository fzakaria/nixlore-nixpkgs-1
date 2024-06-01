From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luv: 1.44.2-1 -> 1.48.0-2
Date: Sat, 01 Jun 2024 15:15:46 +0000
Message-ID: <312959.c2143483237@nixpkgs.nixlore.dev>
In-Reply-To: <312959@nixpkgs.nixlore.dev>
References: <312959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312959#issuecomment-2143483237
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone knows why luv is pinned to 1.44.2 here?

probably to avoid dealing with more issues when updating the lua package set. 

> I targeted master because updating neovim was targeted master. It causes pretty much the same vim plugins rebuilds which are considered cheap. 

This is not the case anymore and anyway there is no hurry to get this merged so please target staging. I suggest to temporarily change the PR to "draft" when doing so to avoid pinging dozens of people. You can change the target branch via the previously mentioned Edit buttion
