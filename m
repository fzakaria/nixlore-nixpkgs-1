From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages: `override` is not supported
Date: Sat, 26 Apr 2025 10:59:42 +0000
Message-ID: <401819.c2832034584@nixpkgs.nixlore.dev>
In-Reply-To: <401819@nixpkgs.nixlore.dev>
References: <401819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401819#issuecomment-2832034584
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, currently all nixpkgs built-in PostgreSQL extensions do not depend on other extensions

Not entirely correct. For example `timescaledb_toolkit` depends on `timescale`. We have not encoded these dependencies, though.

We discussed a dependency mechanism in https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010452374.
