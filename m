From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reth: init at 1.3.12
Date: Mon, 29 Jan 2024 22:37:37 +0000
Message-ID: <284172.c1915697136@nixpkgs.nixlore.dev>
In-Reply-To: <284172@nixpkgs.nixlore.dev>
References: <284172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284172#issuecomment-1915697136
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not add this to the ethereum.nix flake

Already replied on TG but will do here for prosperity:

`reth` is already at [`ethereum.nix`](https://github.com/nix-community/ethereum.nix), which is very useful!

The main motivation for adding it to `nixpkgs` is that I can see `reth` getting a lot of usage, and having it as a part of the default nix binary cache would be a huge UX win for nix+reth users.

While flakes *kind* of allow specifying custom caches, the UX is still far from smooth (see discussion [here](https://discourse.nixos.org/t/ux-problems-with-flakes-and-custom-caches-substituters/23691)).
