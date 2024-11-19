From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Tue, 19 Nov 2024 20:45:51 +0000
Message-ID: <348223.c2486717954@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#issuecomment-2486717954
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is now also an update to `timescaledb_toolkit` available, which adds support for PG17. I suggest you bump that here, too.
> 
> Did you have a look at that, too?
> 
> Without bumping timescaledb_toolkit we can't test `nixosTests.postgresql.timescaledb`, I think.

I can have a look into `timescaledb_toolkit`, `nixosTests.postgresql.timescaledb` ~~builds~~, but master is still on 16.4

EDIT: i was thinking of different attribute
