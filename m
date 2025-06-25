From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: fix merge conflict label
Date: Wed, 25 Jun 2025 11:02:13 +0000
Message-ID: <419836.c3004361894@nixpkgs.nixlore.dev>
In-Reply-To: <419836@nixpkgs.nixlore.dev>
References: <419836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419836#issuecomment-3004361894
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419836-to-release-24.11 origin/release-24.11
cd .worktree/backport-419836-to-release-24.11
git switch --create backport-419836-to-release-24.11
git cherry-pick -x 59ac9479e4675cb052723b971cc02064e85209c8
```
