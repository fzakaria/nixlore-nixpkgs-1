From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 12:11:37 +0000
Message-ID: <376988.c2636560255@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2636560255
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this PR should never have been merged without a release note. No matter how trivial, if it requires manual interference, then it should have notes.

My flake broke in 3 different lines, and I would have to use GitHub :shit:-search to know why if I wasn't pinged. The assertion isn't enough, I saw people in random groups asking where did that error come from (since the backtrace points to a random place). Searching the assertion message in GH points to this PR right now, but in the future it will get lost between the high number of issues+PRs within this repo.
