From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.filecheck: 0.0.24 -> 1.0.1
Date: Mon, 19 May 2025 12:51:53 +0000
Message-ID: <391568.c2890899084@nixpkgs.nixlore.dev>
In-Reply-To: <391568@nixpkgs.nixlore.dev>
References: <391568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391568#issuecomment-2890899084
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you point me at how I can get the right hash for the build script? I was under the assumption that the build would fail with a wrong hash (and then print the expected value), but CI appears to succeed, even with a blank hash. What is the expected way of obtaining such a hash?

@AntonLydike It looks like the correct hash is `sha256-orOfrXqIT/qgwPtEcuuJSK3fwmdRPjx4LmzTshxNN0I=` per https://github.com/NixOS/nixpkgs/pull/391568/checks?check_run_id=39728976447. The other way to get this is with [nix-prefetch-git](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix-prefetch-scripts/default.nix), which returns the same hash when run like so: `nix-prefetch-git https://github.com/antonlydike/filecheck.git v1.0.1`.
