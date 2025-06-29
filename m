From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.16.0 -> 22.17.0
Date: Sun, 29 Jun 2025 14:49:23 +0000
Message-ID: <419727.c3016764025@nixpkgs.nixlore.dev>
In-Reply-To: <419727@nixpkgs.nixlore.dev>
References: <419727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419727#issuecomment-3016764025
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419727-to-release-24.11 origin/release-24.11
cd .worktree/backport-419727-to-release-24.11
git switch --create backport-419727-to-release-24.11
git cherry-pick -x 8f7bfa2f6b9a46b4bca4cce4ae52673ed1c263dd
```
