From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Mon, 15 Jul 2024 21:48:13 +0000
Message-ID: <305773.r2178735262@nixpkgs.nixlore.dev>
In-Reply-To: <305773@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#pullrequestreview-2178735262
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are attempting to modernize this, how about go all the way? :)

Use `nixfmt` (from package `nixfmt-rfc-style`), and use `finalAttrs` (function argument to `mkDerivation`). You can put each step in a dedicated PR.

Bonus: https://github.com/NixOS/nixpkgs/issues/208242 .
