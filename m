From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.108.0 -> 1.109.0
Date: Tue, 25 Jun 2024 15:54:20 +0000
Message-ID: <320824.c2189329925@nixpkgs.nixlore.dev>
In-Reply-To: <320824@nixpkgs.nixlore.dev>
References: <320824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320824#issuecomment-2189329925
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nixpkgs-review didn't show any breakage
> 
> Of course not, it's not the build that's breaking, synapse isn't even in the closure of the clients 🙃

A test is missing then.

> We should probably stop rushing merges. I didn't have the time & energy to investigate on my regular systme updates, but if we give people (myself included) more time to actually test this, we may catch things like that before they hit stable. That said, I don't know how fast the merge was this time, but synapse occasionally publishes a .1 resolving ugly regressions after the .0 release.

No worry. I won't be merging much forward. Dealing with regressions is such a pain.
