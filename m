From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaw: unbreak on GCC 14
Date: Sat, 19 Apr 2025 00:45:40 +0000
Message-ID: <394438.c2816411795@nixpkgs.nixlore.dev>
In-Reply-To: <394438@nixpkgs.nixlore.dev>
References: <394438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394438#issuecomment-2816411795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps it's better to just drop gaw, [don't see any usage of it on github](https://github.com/search?q=path%3A*.nix+%22gaw+%22&type=code).

Some more github-search-fu https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+%2Fgaw%5Cb%2F reveals https://github.com/BalderHolst/nix-config/blob/7de0f4f7f5cbfbcaacbc5cebaced900a555f0d09/pkgs/oss-cad-suite.nix#L45

> The original URL is also three years out of date, so I'd rather not use it. Even if it starts working again.

IMO pre-existing issues should not block otherwise valid PRs, and some consider that a code review antipattern

> The alternative that I suggested indeed requires a convoluted method to automate download.

nerd sniped: https://github.com/NixOS/nixpkgs/pull/399902
