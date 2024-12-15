From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgroonga: 3.2.4 -> 3.2.5
Date: Sun, 15 Dec 2024 14:23:41 +0000
Message-ID: <365378.c2543893395@nixpkgs.nixlore.dev>
In-Reply-To: <365378@nixpkgs.nixlore.dev>
References: <365378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365378#issuecomment-2543893395
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the changelog:

> Added support for PostgreSQL 17.

It's not marked as broken, so no manual action required here.

> Dropped support for PostgreSQL 12.

But we don't have v12 on 24.11 anyway, so we can still backport.
