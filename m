From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.debug.throwTestFailures`: init
Date: Fri, 13 Jun 2025 17:05:57 +0000
Message-ID: <416207.c2970986058@nixpkgs.nixlore.dev>
In-Reply-To: <416207@nixpkgs.nixlore.dev>
References: <416207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416207#issuecomment-2970986058
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how external systems, if any, consume this, so it will need review by the people responsible for CI who know that (and how failures are supposed to be reported).

I'm _reasonably_ confident this is correct, e.g. I didn't change `lib/tests/systems.nix` because it has a comment saying it expects a particular output format:

https://github.com/NixOS/nixpkgs/blob/6cae4972a7405bac89f5eb06b7658ef76bb626e6/lib/tests/systems.nix#L3

But I would still appreciate a review from the people who run CI.
