From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Mon, 11 Nov 2024 20:41:02 +0000
Message-ID: <354811.c2468986481@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2468986481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build log of the `master` build with `--rebuilds` by `nixbuild.net` is similar to that after this change but different from that of OfBorg. Both fail the tests.

Ah, I misread your message earlier. So indeed the test is flaky for aarch64-linux on master already, right?

In this case, I would suggest we just disable the specific test and then continue.
