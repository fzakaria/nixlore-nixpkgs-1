From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: add outputCheck for llvmPackages.llvm.lib
Date: Sat, 12 Apr 2025 15:49:11 +0000
Message-ID: <396419.c2798882677@nixpkgs.nixlore.dev>
In-Reply-To: <396419@nixpkgs.nixlore.dev>
References: <396419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396419#issuecomment-2798882677
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package: added 0, removed 388, changed 675, Rebuild: linux 675, darwin 560

Ok, cool. An additional ~30-40 will go away when the haskell-updates branch is merged, I think.

Now, we're in the neighborhood of 500 - that should be OK for master a few times a year, when PG is updated...

... at least as long as the number of extensions for PG doesn't rise substantially. Every new extension gives us 5 more rebuilds.
