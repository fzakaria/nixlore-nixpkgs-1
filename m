From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: backport patch for mozbz 1955112
Date: Fri, 13 Jun 2025 19:57:33 +0000
Message-ID: <416524.c2971512852@nixpkgs.nixlore.dev>
In-Reply-To: <416524@nixpkgs.nixlore.dev>
References: <416524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416524#issuecomment-2971512852
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-416524-to-release-24.11 origin/release-24.11
cd .worktree/backport-416524-to-release-24.11
git switch --create backport-416524-to-release-24.11
git cherry-pick -x 55d6400db55ae6d75f137e9bd6e9bc8b332fb41a
```
