From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sat, 12 Oct 2024 21:38:58 +0000
Message-ID: <344925.r2364565412@nixpkgs.nixlore.dev>
In-Reply-To: <344925@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#pullrequestreview-2364565412
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just deployed this on some of my servers, one of which hosts an instance of Immich, which uses several postgres extensions: `unaccent` `uuid-ossp` `vectors` (pgvecto.rs) `cube` `earthdistance` and `pg_trgm`.

Seems to be working well
