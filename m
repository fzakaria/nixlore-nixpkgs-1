From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Thu, 22 Jan 2026 02:59:03 +0000
Message-ID: <383812.c3782252339@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-3782252339
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's much point in continuing the discussion. While I fully agree with your frustration about inconsistencies in `lib` and the subsequent motivation to improve it, changing `lib` has far-reaching (in time and space) consequences that we shouldn't underestimate. Four well-known contributors, two of which are lib maintainers, have expressed their disapproval of the approach at this point, which makes me confident to say that this won't be approved. I'll close the PR, but I encourage you to explore other ways of improving `lib`, such as with new differently-named more-consistent sets of functions to deprecate old ones!
