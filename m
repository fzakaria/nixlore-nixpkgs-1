From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Fri, 08 Nov 2024 11:40:36 +0000
Message-ID: <352976.c2464507683@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2464507683
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is causing a lot of rebuilds and thus is hard to test, I am thinking of splitting it up in two pieces - one going to master with everything that causes fewer rebuilds, and one part staying here, causing the big number of rebuilds, but possibly easier to review alone.

Sounds great!

> That is.. unless someone is already convinced that this PR is good to go? Then I'd just rebase over the trivial conflict in numcodecs.

These changes looks good for me. Considering those extra flags and pre/post steps contain package-specific tricks to make them build, it's still safer to at least test if they build successfully.

~Hope we could land this series of changes onto Nixpkgs 24.11.~ Update: I'm not sure about this one. It seems backward-compatible anyway.
