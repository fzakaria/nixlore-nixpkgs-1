From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.dns:_10.0.0_=E2=86=92_10.1.0?=
Date: Tue, 10 Jun 2025 08:23:45 +0000
Message-ID: <414156.c2958142921@nixpkgs.nixlore.dev>
In-Reply-To: <414156@nixpkgs.nixlore.dev>
References: <414156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414156#issuecomment-2958142921
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Yesterday, I ran `nixpkgs-review pr --post-result 414156` on my local aarch64-darwin machine, and it failed to build `jackline` (ref: https://github.com/NixOS/nixpkgs/pull/414156#issuecomment-2952172510). `jackline` depends on `ocamlPackages.dns-client`, which depends on `ocamlPackages.dns`. It claimed tests for `mirage-crypto-rng` is failing. However, the fix for `mirage-crypto-rng` has been merged, so I reran the test, and it passed. I'm sorry that my explanation is unclear.

(The behavior of building `jackline` instead of `ocamlPackages.dns` seems strange when passing a number of this pull request (414156). Is this a bug?)
