From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide/nixos: remove `with lib;` part 12
Date: Wed, 01 Jan 2025 22:25:05 +0000
Message-ID: <369419.c2567165270@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419#issuecomment-2567165270
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, all of the stuff detected by trunk-combined job removals was from other PRs or fixed in the meantime 🤦🏽 as we can see from the eval after merging the revert.

Sigh. I am trying to learn the "mass-evaluate-all-NixOS-tests" strategy that Mic92 [alluded to in the previous PR](https://github.com/NixOS/nixpkgs/pull/335647#issuecomment-2532853130). It took me a few tries to understand the output and how to discern something was already broken vs. newly broken, but I think I got it dialed in.

I've fixed everything that I found in this PR:

- https://github.com/NixOS/nixpkgs/pull/370042

There may be more latent issues for modules without a NixOS test, or in the same modules without a NixOS test covering them.
