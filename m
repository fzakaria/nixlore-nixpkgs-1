From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.{pgvecto-rs,timescaledb_toolkit}: fix build on darwin
Date: Sat, 23 Nov 2024 17:21:15 +0000
Message-ID: <358403.c2495547212@nixpkgs.nixlore.dev>
In-Reply-To: <358403@nixpkgs.nixlore.dev>
References: <358403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358403#issuecomment-2495547212
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this means that backporting to 24.11 should be straight-forward.

Ah, no, because we still have the nixfmt commit for pgvecto-rs on master.

But since we're testing (currently running nixpkgs-review) the older version now, we might as well backport it, too.
