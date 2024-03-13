From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] gotosocial: 0.14.1 -> 0.14.2
Date: Wed, 13 Mar 2024 14:48:48 +0000
Message-ID: <295584.c1994574840@nixpkgs.nixlore.dev>
In-Reply-To: <295584@nixpkgs.nixlore.dev>
References: <295584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295584#issuecomment-1994574840
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Let me dig into this more. @misuzu and I have been dealing with a few flaky tests in the upstream test-suite, so this might need a bit more investigation. For what it's worth, I just built and ran the test suite from this branch on an `aarch64-darwin` machine, and everything passed.
