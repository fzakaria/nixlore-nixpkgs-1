From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncpg: fix build and bump minimum Python version
Date: Sun, 10 Mar 2024 04:32:31 +0000
Message-ID: <294645.c1987085780@nixpkgs.nixlore.dev>
In-Reply-To: <294645@nixpkgs.nixlore.dev>
References: <294645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294645#issuecomment-1987085780
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- khoj
- khoj.dist
- python311Packages.ormar
- python311Packages.ormar.dist
- python312Packages.ormar
- python312Packages.ormar.dist

  28 packages built:

- heisenbridge
- heisenbridge.dist
- maubot (python311Packages.maubot)
- maubot.dist (python311Packages.maubot.dist)
- mautrix-facebook
- mautrix-facebook.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- python311Packages.asyncpg
- python311Packages.asyncpg.dist
- python311Packages.mautrix (python311Packages.mautrix-appservice)
- python311Packages.mautrix.dist (python311Packages.mautrix-appservice.dist)
- python311Packages.orm
- python311Packages.orm.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python312Packages.asyncpg
- python312Packages.asyncpg.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.orm
- python312Packages.orm.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist

The build failures are unrelated to this PR (they fail to build on master as well), so I think those packages are broken.
