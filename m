From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 14:55:33 +0000
Message-ID: <401937.r3408759022@nixpkgs.nixlore.dev>
In-Reply-To: <401937@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#pullrequestreview-3408759022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your first commit is a pretty big chunk. But you keep refactoring it with new abstractions that I would have expected to come earlier, to reduce the churn in each following commit.

Also, since I did review by commit some comments might be obsolete, since you did a refactor later.

That being said, I like how much testing we do for Incus/LXC and only have a few questions. I ran the thing, and it took me 13 minutes, probably due to copying stuff around.
