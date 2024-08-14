From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-semver-checks: 0.33.0 -> 0.33.0-unstable-2024-08-04
Date: Wed, 14 Aug 2024 11:49:04 +0000
Message-ID: <334394.c2288534000@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394#issuecomment-2288534000
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was always told that we do not do this whenever I tried to package something off of a prerelease!

Like most things in Nixpkgs, ask two committers, get three opinions 😆

I suspect I’m more cavalier about it than most; I’m happy packaging a prerelease if any of the following are true:

1. The package is clearly sufficiently dead that we shouldn’t expect another release, but fixes have piled up in the repository since. (Often happens in moribund projects that nonetheless found some time over the years to hit the GitHub merge button on fixes people ran into when trying to keep it going.)

2. Upstream has in some way indicated that they consider prereleases to be acceptable for users, by explicitly recommending them, offering them as a prominent download on their site without warnings of being unstable, giving the go‐ahead to package the HEAD when asked, or explicitly conveying that they intend to get around to cutting a release of the current state at some point.

3. Upstream seems active and disciplined (so we can expect their tree to be kept in a good state and there to be a release that gets us back on the train in a timely fashion), it unblocks some Nixpkgs work that matters to me, and a quick glance at the commits since the last release don’t show any major upheavals or other causes for concern.

This counts as 3 to me, but an upstream release would definitely be better, so hopefully we’ll get one soon!
