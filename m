From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpack: 0.36.1 -> 0.37.0
Date: Fri, 13 Dec 2024 20:12:53 +0000
Message-ID: <364979.c2542229369@nixpkgs.nixlore.dev>
In-Reply-To: <364979@nixpkgs.nixlore.dev>
References: <364979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364979#issuecomment-2542229369
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We inherit the hpack version from Stackage which restricts hpack to a specific version range that doesn't cause brakage according to PVP. `hpack`'s library only has few reverse dependencies so we can probably use the latest version by default to begin with, e.g.:

https://github.com/NixOS/nixpkgs/blob/3566ab7246670a43abd2ffa913cc62dad9cdf7d5/maintainers/scripts/haskell/update-stackage.sh#L58-L74
