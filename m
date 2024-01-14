From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmdstanpy: relax dependency, drop legacy builder
Date: Sun, 14 Jan 2024 03:25:27 +0000
Message-ID: <280777.c1890834491@nixpkgs.nixlore.dev>
In-Reply-To: <280777@nixpkgs.nixlore.dev>
References: <280777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280777#issuecomment-1890834491
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only with this new builder did it actually complain about the version range.

Probably because [python-updates](https://github.com/NixOS/nixpkgs/pull/271586) reintroduced version checking.
