From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-{beta,devedition}-unwrapped: 135.0b9 -> 137.0b2
Date: Mon, 10 Mar 2025 07:03:47 +0000
Message-ID: <387931.c2709615040@nixpkgs.nixlore.dev>
In-Reply-To: <387931@nixpkgs.nixlore.dev>
References: <387931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387931#issuecomment-2709615040
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387931-to-release-24.11 origin/release-24.11
cd .worktree/backport-387931-to-release-24.11
git switch --create backport-387931-to-release-24.11
git cherry-pick -x 3adbd6b16c58cfb81031298fa33174468fee9bcf b2e2cc5afe9fd96c55225ce64876efad73b5cf7a
```
