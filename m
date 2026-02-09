From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Mon, 09 Feb 2026 20:59:38 +0000
Message-ID: <415633.c3873825832@nixpkgs.nixlore.dev>
In-Reply-To: <415633@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#issuecomment-3873825832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-ci you might be interested in a bunch of failing PR workflows around the same time, for example https://github.com/NixOS/nixpkgs/actions/runs/21837954377 from this PR. These all fail due to some rate limiting issue, which is interesting, because the response headers also clearly say that there are massive numbers of requests still allowed.

It seems to have resolved itself by now, not sure whether this came up before and anyone is aware.
