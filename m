From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 21.25 -> 22.7; ghc: 9.4.8 -> 9.6.4
Date: Mon, 04 Mar 2024 14:38:44 +0000
Message-ID: <279413.c1976731064@nixpkgs.nixlore.dev>
In-Reply-To: <279413@nixpkgs.nixlore.dev>
References: <279413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279413#issuecomment-1976731064
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there is still a lot of breakage on https://github.com/cdepillabout/nix-haskell-updates-status but most of it is probably not blocking.

Apparently the ghc 9.8 build on darwin is broken, would be great if someone could fix that.

Besides that I suggest merging this soon but we haven’t settled on a specific date, yet. I suggested Saturday the 16th, but there was also a desire to merge even earlier.
