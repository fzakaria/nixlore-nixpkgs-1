From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sat, 22 Mar 2025 03:50:12 +0000
Message-ID: <342961.c2744962436@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2744962436
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the status with this PR?

Stale due to time constraints with life and insufficient hardware to iteratively test updates to this suite of packages. It took me about 10 cycles of rebuilds across almost 3 days to finally be able to build every single package successfully, and while I will admit that its not a very good look, the issue is external to the update action itself. I suspect hardware limitations when doing the tests was part of the reason why, as the build action only ever failed when the `checkPhase` fired. Nonetheless I didn't do too much to check it, and considering how long my system took to build this software, I cannot reasonably put myself through another cycle of rebuilds just to debug/update.

If you're more curious into everything that's happened please start reading from around [this comment](https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2422814927) from this PR.
