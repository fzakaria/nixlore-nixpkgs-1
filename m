From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: switch back to CMake and fix static
Date: Sun, 05 Jan 2025 21:14:30 +0000
Message-ID: <366566.r2530965387@nixpkgs.nixlore.dev>
In-Reply-To: <366566@nixpkgs.nixlore.dev>
References: <366566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366566#pullrequestreview-2530965387
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> When this used CMake previously, `-DCMAKE_SKIP_BUILD_RPATH=OFF` was required for the tests to pass on Darwin. We'll see if that's still necessary, either via OfBorg or if somebody wants to try a test build on Darwin themself.

Apparently not. Built on `x86_64-darwin` (rebased on top of `master`).

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
