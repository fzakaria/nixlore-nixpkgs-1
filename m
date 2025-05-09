From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.2830.0 -> 4.10.2891.0
Date: Fri, 09 May 2025 19:12:10 +0000
Message-ID: <404851.c2867656735@nixpkgs.nixlore.dev>
In-Reply-To: <404851@nixpkgs.nixlore.dev>
References: <404851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404851#issuecomment-2867656735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404851-to-release-24.11 origin/release-24.11
cd .worktree/backport-404851-to-release-24.11
git switch --create backport-404851-to-release-24.11
git cherry-pick -x 5040abe52791fc093448415bf486ce353eb61a95
```
