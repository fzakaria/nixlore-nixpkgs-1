From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.8.5 -> 5.8.6
Date: Fri, 27 Dec 2024 13:30:36 +0000
Message-ID: <368531.c2563704576@nixpkgs.nixlore.dev>
In-Reply-To: <368531@nixpkgs.nixlore.dev>
References: <368531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368531#issuecomment-2563704576
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-368531-to-release-24.05 origin/release-24.05
cd .worktree/backport-368531-to-release-24.05
git switch --create backport-368531-to-release-24.05
git cherry-pick -x 1eb2afe80af9bfe1816219c715960c28cdb28a63
```
