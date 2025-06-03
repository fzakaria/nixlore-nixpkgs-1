From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqalculate: Make it easier to change gnuplot hardcoding
Date: Tue, 03 Jun 2025 13:32:17 +0000
Message-ID: <412773.c2935264013@nixpkgs.nixlore.dev>
In-Reply-To: <412773@nixpkgs.nixlore.dev>
References: <412773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412773#issuecomment-2935264013
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add in a configure option upstream and set it via `configureFlags` instead to reduce future maintenance burden.

That might help us a bit, but I tend to avoid this too, as that would still require users to recompile the package, just for this small change to happen. Here's an upstream issue:

- https://github.com/Qalculate/libqalculate/issues/796

P.S:

@cyclic-pentane IIRC that when changing a GitHub username you should be able to link the two accounts. And, as far as the Nixpkgs community is concerned, please change your handle at:

https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

And also other packages' `meta.maintainers` - so it'd be easier to find you.
