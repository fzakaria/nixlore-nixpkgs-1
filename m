From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:59:31 +0000
Message-ID: <272380.c2212575034@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2212575034
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, that sounds like goals for a v2.

I don't see how the version is relevant.
This adds a large chunk of functionality and it's unclear how other contributors can change it.

If the instructions are "We're sorry, but you'll have to find call sites yourself and build a few. We'd like to build a representative test suite; contributions welcome.", then that's better than nothing, because it acknowledges the problem and invites contributions.

> all the packages you converted are enough of a test for a v1.

If you could gather a few builds in a `tests.nix` file or something, that already goes a long way.

I'll leave it up to @chayleaf to decide what the other contributors should do to make sure that they don't regress existing functionality.
