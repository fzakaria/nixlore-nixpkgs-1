From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 29 Sep 2024 06:32:12 +0000
Message-ID: <342961.c2381129639@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2381129639
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 786 failed is a concern, I've unfortunately ran out of time tonight to look at this but I'll try to get a build running tomorrow morning or after I work.

Thanks for the help! I'll leave a build running overnight as my system is nowhere near strong enough to build these in an hour unfortunately, but hopefully I can glean some useful information. Originally I used `nixpkgs-review rev HEAD` on my machine, which showed 500~ packages needed rebuilding. This time I'm also going to use `nixpkgs-review pr 342961`, though I've no idea why they'd be different. Perhaps I misread the output of the command earlier.

EDIT: Honestly though now I wonder why was ofberg able to successfully evaluate? Does it not consider failing builds as a reason to fail the ci check?
