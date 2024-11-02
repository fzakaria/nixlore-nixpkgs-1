From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.zodbpickle: 4.1 -> 4.1.1
Date: Sat, 02 Nov 2024 11:59:07 +0000
Message-ID: <353097.c2452967031@nixpkgs.nixlore.dev>
In-Reply-To: <353097@nixpkgs.nixlore.dev>
References: <353097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353097#issuecomment-2452967031
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 353097` at 6d68f205 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :white_check_mark: 8 packages built:

- python311Packages.zodb
- python311Packages.zodbpickle
- python312Packages.zodb
- python312Packages.zodbpickle
- sbomnix
- vulnix
- vulnix.doc
- vulnix.man

--------

Result of `nixpkgs-review pr 353097` at 6d68f205 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :x: 4 packages failed to build:

- sbomnix
- vulnix <https://gist.github.com/natsukium/450fb8a9baed4e7a58dcdd976d94045b>
- vulnix.doc <https://gist.github.com/natsukium/a23dd1d32228907ec1e8e6a8c9a8e15e>
- vulnix.man <https://gist.github.com/natsukium/230210f0bd59e7af97bdd6a67876bbfe>

  :white_check_mark: 4 packages built:

- python311Packages.zodb
- python311Packages.zodbpickle
- python312Packages.zodb
- python312Packages.zodbpickle
