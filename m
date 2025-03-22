From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(ghc): address cc-wrapper warning on darwin
Date: Sat, 22 Mar 2025 01:41:26 +0000
Message-ID: <391975.c2744879354@nixpkgs.nixlore.dev>
In-Reply-To: <391975@nixpkgs.nixlore.dev>
References: <391975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391975#issuecomment-2744879354
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, tangential note for anyone building ghc on darwin -- the compiler config in `top-level/haskell-packages` says the bindists don't work on darwin so it uses a nix-built compiler instead. but for getting up and running faster, I switched `bootPkgs` to the 9.6.3 bindist and it worked fine. whatever bug led to that choice has apparently been fixed upstream.
