From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-semver-checks: 0.33.0 -> 0.33.0-unstable-2024-08-04
Date: Wed, 14 Aug 2024 19:54:26 +0000
Message-ID: <334394.c2289754514@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394#issuecomment-2289754514
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fantastic software @obi1kenobi 💜

I don’t think there’s anything in particular that would help Nixpkgs beyond the usual good practices – regular releases with CI assurance that keep on top of new compiler and dependency versions. Anything that’s published via GitHub releases is something we can create automatic update PRs on our end for.

If I had to make a suggestion, it would be to test with the latest nightly compiler in your CI (in addition to your MSRV, of course). That way this issue would have been flagged up earlier and it’s more likely you could have cut a release that works on 1.80 before the final version was released. (And, of course, the same goes for bumping crate dependencies and making sure everything still works after that, but given the nature of the tool I don’t think there’s anything new I could tell you about that!)
