From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4d-minesweeper: fix package name
Date: Thu, 25 Apr 2024 13:05:27 +0000
Message-ID: <306763.c2077135522@nixpkgs.nixlore.dev>
In-Reply-To: <306763@nixpkgs.nixlore.dev>
References: <306763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306763#issuecomment-2077135522
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a big fan of the `_` naming; isn't there a better way? I.e. `minesweeper-4d`?

The upstream project is called [4D-Minesweeper](https://github.com/gapophustu/4D-Minesweeper) so it wouldn't be quite accurate.

I have actually noticed that `pkgs."4d-minesweeper"` *does* work. But I feel like large parts of the ecosystem are going to be confused by this. In fact this package also doesn't appear on https://search.nixos.org/packages
