From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.linear-operator: fix build
Date: Sat, 03 Feb 2024 06:48:46 +0000
Message-ID: <285963.c1925172141@nixpkgs.nixlore.dev>
In-Reply-To: <285963@nixpkgs.nixlore.dev>
References: <285963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285963#issuecomment-1925172141
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285963` at 7d7031f2 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python311Packages.ax
- python311Packages.botorch <https://gist.github.com/natsukium/b6eb1d3a05786052150a2d3949a1581f>
- python311Packages.optuna

  2 packages built successfully:

- python311Packages.gpytorch
- python311Packages.linear-operator

--------

Result of `nixpkgs-review pr 285963` at 7d7031f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python311Packages.ax
- python311Packages.botorch <https://gist.github.com/natsukium/e9cd1fa9c7c7fb3954c38be41ddde668>
- python311Packages.optuna

  2 packages built successfully:

- python311Packages.gpytorch
- python311Packages.linear-operator
