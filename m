From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Sun, 29 Sep 2024 11:20:43 +0000
Message-ID: <345260.c2381317877@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#issuecomment-2381317877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Started a nixpkgs-review run [...]

- [x] python3Packages.asyncpg (no support for v17, yet)
- [x] python3Packges.psycopg (still worked on in https://github.com/psycopg/psycopg/pull/917)
- [x] zammad (because of pg gem at very old version 1.2.3)

I can't nearly complete a run of it, though, without crashing my machine.

I would love to have a way to only test direct reverse dependencies of `postgresql` - but I don't know how.
