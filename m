From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 18 Aug 2025 18:33:46 +0000
Message-ID: <402198.c3197988070@nixpkgs.nixlore.dev>
In-Reply-To: <402198@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#issuecomment-3197988070
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I want to make you aware that this PR causes a regression for at least  [zfs](https://hydra.nixos.org/build/305140085/nixlog/2)  and possibly [v4l_loopback](https://hydra.nixos.org/build/305142598/nixlog/2). I was trying to bisect the build error for zfs.

The bisect on zfs_2_3 build this result e9b2edb4916328647571aee01b2a83c02e585df5 in being the first bad commit, double checked that a155990361349d1e871c0e09a0a81ce754c759b6 (parent) still builds

Havent checked for v4l_loopback in more detail (just found it randomly by clicking hydra logs). But the logs look quite similar to me
