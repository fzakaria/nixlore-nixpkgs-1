From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 15:07:23 +0000
Message-ID: <401937.c3478031518@nixpkgs.nixlore.dev>
In-Reply-To: <401937@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#issuecomment-3478031518
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your first commit is a pretty big chunk. But you keep refactoring it with new abstractions that I would have expected to come earlier, to reduce the churn in each following commit.

Sorry, I started off with some of the simple porting and only later added the new abstractions. Will try and think ahead next time.

> That being said, I like how much testing we do for Incus/LXC and only have a few questions. I ran the thing, and it took me 13 minutes, probably due to copying stuff around.

From a cold run? 13 minutes seems reasonable as it has to build a couple images and the tests itself. In hindsight my timings are from subsequent runs.
