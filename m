From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 13:20:52 +0000
Message-ID: <352966.c2452988481@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2452988481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The easiest approach would be to add this to the respective files (i.e. `nixos/tests/postgresql.nix`), but this would be kinda awkward because we'd then have the `passthru` thing to create tests for a given version and all instantiated versions right next to it.

And that would still only allow to test e.g. `nixosTests.postgresql` for all versions at once. I was thinking about a way to test `nixosTests.postgresql`+ `nixosTests.postgresql-wal-receiver` + ... etc. all in one go, but for all versions.
