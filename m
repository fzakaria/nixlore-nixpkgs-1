From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: save luarocks config as derivation
Date: Sun, 26 Nov 2023 01:32:39 +0000
Message-ID: <269402.c1826461706@nixpkgs.nixlore.dev>
In-Reply-To: <269402@nixpkgs.nixlore.dev>
References: <269402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269402#issuecomment-1826461706
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs eval memory usage has gone up in the recent days, I found this pr by looking at [the search](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+base%3Amaster+NOT+in%3Atitle+Backport+) and this seems to be a plausible cause as it adds 100K(estimation by @Kranzes) derivations?
