From: "Whovian9369" <Whovian9369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Mon, 17 Nov 2025 05:45:29 +0000
Message-ID: <364796.c3540077746@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#issuecomment-3540077746
X-GitHub-Login: Whovian9369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's slightly scary to see a nixpkgs email mentioning flakes that I maintain myself! I can replicate that issue with a copy of the Nixpkgs package, and with an updated `flake.lock` on `nix-game-preservation`.

After doing some testing on my end with the Nixpkgs version of the package, I updated the `flake.lock` for my `nix-game-preservation` flake linked by Keenan. Based on the repo's `git diff`, the issue seems to have begun between ae814fd3904b621d8ab97418f1d0f2eb0d3716f4 and c5ae371f1a6a7fd27823bc500d9390b38c05fa55. (At least that's "only" 1 week of Nixpkgs commits to sort through, though I do not envy the person doing that.)

Edit: It appears that de21549a840b / #457894 breaks it, which means I need to dig deeper here.
