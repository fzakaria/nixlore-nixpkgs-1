From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.27.1 -> 5.27.1-unstable-2024-11-03
Date: Tue, 26 Nov 2024 13:53:19 +0000
Message-ID: <359062.c2500863452@nixpkgs.nixlore.dev>
In-Reply-To: <359062@nixpkgs.nixlore.dev>
References: <359062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359062#issuecomment-2500863452
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of my work to unpin and remove old Boost versions; it unpins Boost, so I tested it against `staging`, which just switched the default from 1.81 to 1.86. It’s possible that it would work with 1.81, but I didn’t bother testing it twice since there’s quite a lot of stuff to churn through and some of it definitely wants Boost > 1.81. If you want it to go to `master` then I can rebase and check if the test still passes with Boost 1.81, but I figured it’s not so urgent that it can’t wait a few weeks.

(IIRC it’s also to fix the package with GCC 14 which is currently in `staging`.)
