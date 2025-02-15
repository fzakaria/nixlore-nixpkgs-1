From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boxx: fix build
Date: Sat, 15 Feb 2025 20:16:37 +0000
Message-ID: <382056.c2661086492@nixpkgs.nixlore.dev>
In-Reply-To: <382056@nixpkgs.nixlore.dev>
References: <382056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382056#issuecomment-2661086492
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, the build for `bpycv` itself currently succeeds only because its tests are performed in a separate derivation (instead of `checkPhase`). While the package itself technically "builds" after `boxx` tests were removed, it is still fundamentally broken due to some changes in the python API in Blender v4.
