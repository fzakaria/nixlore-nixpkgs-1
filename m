From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 19:23:54 +0000
Message-ID: <371337.c2573763614@nixpkgs.nixlore.dev>
In-Reply-To: <371337@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#issuecomment-2573763614
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, I'd add a regression test for this. But I don't see any existing tests to add to; `tests.testers` is just an alias for `testers`...

Looking at the stdenv tests, that has a bunch of stuff I don't currently understand relating to `buildPackages` and getting an "early" instance of pkgs. Is any of that also required for testing `testers`?

Or is there a test file somewhere I missed?
