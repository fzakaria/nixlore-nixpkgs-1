From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/taler: update modules; fix tests
Date: Sun, 01 Jun 2025 04:12:33 +0000
Message-ID: <412297.c2926456583@nixpkgs.nixlore.dev>
In-Reply-To: <412297@nixpkgs.nixlore.dev>
References: <412297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412297#issuecomment-2926456583
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code looks good to me, outside of some design weirdness with the `common` files, which is a bit unavoidable since they're already in the repo. One place that felt notably odd, but besides that looks good.

This is the best way I found to re-use code since there is a lot of duplication across components, but I'm happy to discuss any design improvements, which we can iterate on in future PRs.
