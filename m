From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Sat, 16 Nov 2024 13:23:33 +0000
Message-ID: <348223.c2480559422@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#issuecomment-2480559422
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now also an update to `timescaledb_toolkit` available, which adds support for PG17. I suggest you bump that here, too.

I left both of them out of #356283. I did test that the new update script there, works for timescaledb and timescaledb_toolkit, too. Thus, we will be notified of new updates in the future.

Shall we go ahead with this now?
