From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luasnip: 2.2.0-1 -> 2.3.0-1
Date: Tue, 07 May 2024 12:16:12 +0000
Message-ID: <309762.c2098270476@nixpkgs.nixlore.dev>
In-Reply-To: <309762@nixpkgs.nixlore.dev>
References: <309762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309762#issuecomment-2098270476
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we try running the tests ? check out haskell-tests.nvim for an example

I think that should be fine to enable in a separate PR.
Getting tests working for luasnip might be a bit trickier than for haskell-tools because you would probably need to patch the Makefile.
