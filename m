From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.6 -> 0.3.8
Date: Fri, 21 Mar 2025 21:22:54 +0000
Message-ID: <391734.r2707288599@nixpkgs.nixlore.dev>
In-Reply-To: <391734@nixpkgs.nixlore.dev>
References: <391734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391734#pullrequestreview-2707288599
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried to run the same on a different machine and I'm afraid that `deepClone` won't work because there's a bug in its implementation that makes it not deterministic: https://github.com/NixOS/nixpkgs/issues/100498 :(

We will probably have to go with overriding the variable until this is fixed in the fetcher.
