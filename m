From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.19 -> 0.4.20
Date: Mon, 13 Nov 2023 14:31:54 +0000
Message-ID: <265417.c1808275535@nixpkgs.nixlore.dev>
In-Reply-To: <265417@nixpkgs.nixlore.dev>
References: <265417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265417#issuecomment-1808275535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Delete this following patch seems to solve the problem, `jaxlib` will build, `jax` will also build, but failed in one unit test `tests/qdwh_test.py:testQdwhWithTinyElement`, but I don't think that's our problem.

This patch was indeed what was preventing the build to work.

I removed it and it seems to work fine.
Actually, I haven't observed a single test failure.
