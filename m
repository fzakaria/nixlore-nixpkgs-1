From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.csound-expression-typed: unbreak
Date: Thu, 30 Nov 2023 21:53:03 +0000
Message-ID: <271229.c1834621292@nixpkgs.nixlore.dev>
In-Reply-To: <271229@nixpkgs.nixlore.dev>
References: <271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271229#issuecomment-1834621292
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zeuner. Thank you for your contributions.

I am very sorry that so far no one had time to react to your PRs.

To the matter on hand: You are right a change to hackage-packages.nix is not feasible. We do this with overrides. Have a look at configuration-common.nix for tons of examples.

Secondly, we really don’t like shipping our own patches in nixpkgs. And your patch is huuuuge and it seems to contain tons of changes which are not required to make the package build. We should really find a better solution than that. Is there no chance that we can get a new upstream release?
