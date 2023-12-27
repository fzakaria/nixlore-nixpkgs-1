From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 20:25:02 +0000
Message-ID: <277064.c1870605406@nixpkgs.nixlore.dev>
In-Reply-To: <277064@nixpkgs.nixlore.dev>
References: <277064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277064#issuecomment-1870605406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand. However, `ofborg` still uses 22.05: [NixOS/ofborg@`released`/flake.nix#L4](https://github.com/NixOS/ofborg/blob/released/flake.nix?rgh-link-date=2023-12-27T13%3A17%3A17Z#L4) . So what would be the proposed way to handle this if we can't fix 22.05 in `nixpkgs`?

https://github.com/NixOS/ofborg/issues/670

We can't push to nixos-22.11 and the advancing of channels is likely already deactivated.

right @vcunat ?
