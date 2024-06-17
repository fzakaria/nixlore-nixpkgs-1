From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-top-n: fix self-inclusive src
Date: Mon, 17 Jun 2024 20:25:57 +0000
Message-ID: <320580.r2123842983@nixpkgs.nixlore.dev>
In-Reply-To: <320580@nixpkgs.nixlore.dev>
References: <320580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320580#pullrequestreview-2123842983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like this has to be tested very unconventially using `pkgs/development/julia-modules/tests/run_tests.sh` (also needs a bunch of experimental features in the daemon to be enabled!).

Tested it though, and it looks good. For future PRs it would be great to also include in the description how it can be tested ;)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
