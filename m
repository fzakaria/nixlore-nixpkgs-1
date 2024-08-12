From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.reflex: init at 0.5.9
Date: Mon, 12 Aug 2024 08:54:10 +0000
Message-ID: <333337.c2283429114@nixpkgs.nixlore.dev>
In-Reply-To: <333337@nixpkgs.nixlore.dev>
References: <333337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333337#issuecomment-2283429114
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333337` at c1dfc595 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python311Packages.reflex
- python311Packages.sqlalchemy-file <https://gist.github.com/natsukium/a9323ccb24211260293de2e5a6a44b97>
- python311Packages.starlette-admin

  5 packages built successfully:

- python311Packages.reflex-hosting-cli
- python312Packages.reflex
- python312Packages.reflex-hosting-cli
- python312Packages.sqlalchemy-file
- python312Packages.starlette-admin
