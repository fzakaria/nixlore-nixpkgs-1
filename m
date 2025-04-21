From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresqlPackages: add "asserts" option to postgresqlTestExtensions
Date: Mon, 21 Apr 2025 10:58:10 +0000
Message-ID: <398205.c2818175422@nixpkgs.nixlore.dev>
In-Reply-To: <398205@nixpkgs.nixlore.dev>
References: <398205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398205#issuecomment-2818175422
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The removed VM tests need to be removed from `nixos/tests/postgresql/default.nix`.

Ah right, thanks. Fixed.

> The one for `pgvecto-rs` can also be done, once #394089 is through.

Did that as well. The test itself is pretty useless, because it doesn't really test `pgvecto-rs`, but rather fulltext search (?) - but fixing that is for a different time. One VM test less.
