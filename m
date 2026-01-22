From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Thu, 22 Jan 2026 03:08:47 +0000
Message-ID: <383812.c3782280529@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-3782280529
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I fully agree with your frustration about inconsistencies in `lib` and the subsequent motivation to improve it, changing `lib` has far-reaching (in time and space) consequences that we shouldn't underestimate. Four well-known contributors, two of which are lib maintainers, have expressed their disapproval of the approach at this point, which makes me confident to say that this won't be approved.

sadge, but at least I tried.

> such as with new differently-named more-consistent sets of functions to deprecate old ones

Are you hinting at deprecating this function too? My understanding is that `lib` is rather guarded and just throwing more functions at it (that already exist, to some extent) is bad. Hence, why the existing function was edited instead of making new but very similar one.
