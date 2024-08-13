From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specialisation: limit the allowed characters in specialisation names
Date: Tue, 13 Aug 2024 19:48:04 +0000
Message-ID: <333952.c2287008456@nixpkgs.nixlore.dev>
In-Reply-To: <333952@nixpkgs.nixlore.dev>
References: <333952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333952#issuecomment-2287008456
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's interesting this PR, newer than #333857, while having a broken solution, got merged first. And even almost hit nixos-unstable. What went wrong? No research for duplicates before opening it? Wrong/Unrelated committers tagged for reviewing (here and/or there)? It would be convenient to understand and avoid this in the future.
> 
> Release notes would have been cool. Add a test for "rebuilding-specialisations" too.

I already spoke with @JulienMalka in private and apologized for being a bit too trigger-happy here. Didn't expect this to cause a lot of regressions, and I was wrong. Sorry.
