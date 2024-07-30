From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 15 -> 16 for 24.11+
Date: Tue, 30 Jul 2024 19:21:58 +0000
Message-ID: <329611.r2208498990@nixpkgs.nixlore.dev>
In-Reply-To: <329611@nixpkgs.nixlore.dev>
References: <329611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329611#pullrequestreview-2208498990
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This also rebuilds all packages linking against `libpq.so` to use postgresql 16.
> 
> After re-reading https://www.postgresql.org/docs/16/release-16.html I don't see any major risks about doing that.

Agreed.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
