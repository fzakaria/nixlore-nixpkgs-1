From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-{beta,devedition}-unwrapped: 140.0b9 -> 141.0b2
Date: Fri, 27 Jun 2025 18:52:44 +0000
Message-ID: <420273.c3014076068@nixpkgs.nixlore.dev>
In-Reply-To: <420273@nixpkgs.nixlore.dev>
References: <420273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420273#issuecomment-3014076068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-420273-to-release-24.11 origin/release-24.11
cd .worktree/backport-420273-to-release-24.11
git switch --create backport-420273-to-release-24.11
git cherry-pick -x 6c57a54925d72a9142c65c1171c0e86a93c8ae50 b79ae227e152989f0abd2fe5e34bb5cfefddbf1f
```
