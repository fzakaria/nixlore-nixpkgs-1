From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: shutdown on failure
Date: Sun, 23 Mar 2025 13:02:40 +0000
Message-ID: <389938.c2746201298@nixpkgs.nixlore.dev>
In-Reply-To: <389938@nixpkgs.nixlore.dev>
References: <389938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389938#issuecomment-2746201298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this only triggered ~180 rebuilds, it won't be enough on its own to reduce the number of rebuilds for PostgreSQL to allow direct updates to master, yet. Putting this on draft, until:
- #391950 is done, which should have a bigger impact for now
- the haskell package set is using `libpq` instead of `postgresql` - I haven't come around to looking into that, yet.
