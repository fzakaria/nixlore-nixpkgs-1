From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Mon, 17 Jun 2024 12:49:19 +0000
Message-ID: <320323.c2173313894@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-2173313894
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw postgresql suggests to perform a reindex before doing that: https://www.postgresql.org/docs/current/sql-altercollation.html

I'm not entirely sure about template1, but for postgres you'll probably want to do that. However, I don't think doing a REINDEX on each restart doesn't seem nice as well.

cc @wolfgangwalther for opinions.
