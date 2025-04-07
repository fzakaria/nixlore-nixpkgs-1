From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Mon, 07 Apr 2025 10:29:52 +0000
Message-ID: <391950.c2782853421@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2782853421
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsMusl fails the tests with some diff for EXPLAIN output in the regression tests. This appears to be the case already **before** this PR, I will investigate when that broke

ftr, this broke in 8c25817ccd14d84801c9eb073e33b713dbcbc277, i.e. when updating LLVM to v19. Will try to reproduce elsewhere and investigate upstream.
