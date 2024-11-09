From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-dump-anon: use latest postgresql available
Date: Sat, 09 Nov 2024 17:15:28 +0000
Message-ID: <354526.c2466302729@nixpkgs.nixlore.dev>
In-Reply-To: <354526@nixpkgs.nixlore.dev>
References: <354526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354526#issuecomment-2466302729
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most applications using libpq 16 will just keep working with a v17 server.

Practical example: I just updated PostgREST's CI to test with v17 server as well, but still linking the app against v16. All works fine.
