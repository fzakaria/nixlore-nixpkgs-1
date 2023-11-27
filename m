From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] haskellPackages: update stackage and hackage
Date: Mon, 27 Nov 2023 02:06:17 +0000
Message-ID: <268652.c1827018086@nixpkgs.nixlore.dev>
In-Reply-To: <268652@nixpkgs.nixlore.dev>
References: <268652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268652#issuecomment-1827018086
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

termonad is currently failing because `gi-vte` is failing to compile.  I sent a PR trying to fix gi-vte here: https://github.com/haskell-gi/haskell-gi/pull/420.  I imagine we can just ignore it and leave it broken this round (without marking it broken?), and it should just start working again next round as long as a new `gi-vte` version has been released.
