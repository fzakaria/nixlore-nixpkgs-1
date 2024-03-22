From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test for nix-env regressions
Date: Fri, 22 Mar 2024 15:36:38 +0000
Message-ID: <297629.c2015359909@nixpkgs.nixlore.dev>
In-Reply-To: <297629@nixpkgs.nixlore.dev>
References: <297629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297629#issuecomment-2015359909
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

advantages of nix-env:
* interface more familiar to traditional package manager users.
* allows upgrading individual packages (useful for users with slow internet connections)
* allows easy installation of local derivations (useful for installing packages not yet included in any package sets)

until `nix profile` is considered stable, we should support `nix-env`.

there's actually not that much surface area to test, it's basically just changes to `meta.priority` and derivation names.

> PS some other reasons why nix-env is terrible: https://web.archive.org/web/20240310235021/https://stop-using-nix-env.privatevoid.net/

several of those
