From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Mon, 06 Nov 2023 21:50:00 +0000
Message-ID: <263111.c1796664955@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1796664955
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it’s not like one could just revert one commit in general (especially the CMake one  that changes the build system in use).

And that’s exactly the point - the individual commits all touching the same file for what is essentially just a version bump are just rolled into a single commit.

>Per-commit diffs are much easier to read and understand when their summary states one logical change. They are also useful when you actually  encountered an issue and want to find its source (be it by reading the summaries of commits or by using git bisect).

Again, there is nothing special in this - it’s a very straight-forward version bump so the individual commits are not interesting. If you feel that anything in the code could benefit from additional information, adding a few comments would be very helpful.

> That said, I don’t care too much about protecting these opinions, so I squashed the commits anyway.

Super.



:+1:
