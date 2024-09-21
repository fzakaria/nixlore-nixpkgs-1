From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.numpyro: 0.15.2 -> 0.15.3
Date: Sat, 21 Sep 2024 21:14:16 +0000
Message-ID: <342734.c2365322520@nixpkgs.nixlore.dev>
In-Reply-To: <342734@nixpkgs.nixlore.dev>
References: <342734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342734#issuecomment-2365322520
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arviz` fails on `aarch64-darwin` fails on `aarch64-darwin` by segfaulting during tests.
This is not a regression. When forcing the rebuild on `master` it does the same.
So I guess that it has somehow been built successfully on hydra and cached since then.
