From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Fri, 22 Nov 2024 00:18:39 +0000
Message-ID: <354823.c2492615011@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2492615011
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is not enough, then you can just add those tests to `disabledTests`.

I've added tests that are touching network to the `disabledTests`. I can't run
`nixpkgs-review` locally since its memory usage climbs steadily until it would
crash just as any other described here[1].

If the ofborg runs are done in the morning I can give another try to run it
locally.

But now it builds without `--option sandbox false`.

[1]: https://github.com/Mic92/nixpkgs-review/issues/103
