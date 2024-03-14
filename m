From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] validator-nu: 22.9.29 -> 23.4.11-unstable-2023-12-18
Date: Thu, 14 Mar 2024 12:32:36 +0000
Message-ID: <294774.r1936527224@nixpkgs.nixlore.dev>
In-Reply-To: <294774@nixpkgs.nixlore.dev>
References: <294774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294774#pullrequestreview-1936527224
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why `nix run nixpkgs#nixpkgs-review -- pr --post-result 294774` printed `Nothing to be built` for me, but happy to report that I was able to build and run the changes proposed in this PR on aarch64-darwin.

ℹ️ `./result/bin/vnu --version` prints `24.3.14` me. I find this a bit confusing as I'd expect something along the lines of `23.4.11`.

Minor nit: The commit message `validator-nu: add myself to maintainers` is more helpful to others when it reads `validator-nu: add ivan to maintainers`
