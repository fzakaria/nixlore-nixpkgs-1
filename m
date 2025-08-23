From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Sat, 23 Aug 2025 13:14:20 +0000
Message-ID: <425384.c3216966629@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#issuecomment-3216966629
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper fix is in #426704, but that's still in staging - but this PR is superseded by that, so closing.

https://github.com/NixOS/nixpkgs/commit/ae730b371bcd426f2e2aee4c532d3be76949d855 should certainly only be a temporary thing.

IIRC, the only other packages that were affected had their tests disabled and re-enabled as part of #426704, so I think we should be good.
