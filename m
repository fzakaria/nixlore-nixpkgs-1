From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Fix on macOS
Date: Fri, 13 Dec 2024 16:28:35 +0000
Message-ID: <364757.c2541814423@nixpkgs.nixlore.dev>
In-Reply-To: <364757@nixpkgs.nixlore.dev>
References: <364757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364757#issuecomment-2541814423
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Lix] suddenly could behave slightly different than the package build

@SuperSandro2000 That's just not true — Lix is 100% drop-in compatible with CppNix. If the differences between Lix and CppNix 2.18 are too big for the Nixpkgs' maintainers' appetite, please re-add the non-broken versions of CppNix back into Nixpkgs so that we can continue to use `cabal2nix`.

It is not reasonable to expect every macOS user to add overlays to fix an extremely widely used script.
