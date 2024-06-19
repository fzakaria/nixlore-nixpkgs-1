From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Wed, 19 Jun 2024 08:31:46 +0000
Message-ID: <313982.c2178084263@nixpkgs.nixlore.dev>
In-Reply-To: <313982@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2178084263
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the options are:

- run the tests, fail the build if any failure: we got a high confidence on the build, the build itself is flaky.
- run the tests, retry on failure: we got a less high confidence on the build, it's building more reliably.
- don't run the tests: low confidence on the build, it's building as reliably.

IMO the middle point is the best tradeoff, but that's certainly a subjective call.
