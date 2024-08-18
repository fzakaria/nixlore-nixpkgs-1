From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 18 Aug 2024 16:18:48 +0000
Message-ID: <333546.c2295315611@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2295315611
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell *currently*, it's more or less impossible to build `stats` from source code, so I'm going to put this PR in draft, and hopefully in the future, it would be possible to build it from source.

I want to do a final ping to @NixOS/darwin-maintainers. If anyone has experience with Xcode, I would appreciate a review. The main issue is that `Ditto` always fails on either `Kit.swiftmodule`, `Kit-Swift.h`, or some other file. Every rebuild is a gamble on what error you get, even with no changes made to the file.

Running the build command outside Nix with Apple's XCode produces a `Stats.app` ready to be used.
