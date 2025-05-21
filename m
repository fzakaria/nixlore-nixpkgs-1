From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.15.1 -> 22.16.0
Date: Wed, 21 May 2025 19:42:24 +0000
Message-ID: <409459.c2899052075@nixpkgs.nixlore.dev>
In-Reply-To: <409459@nixpkgs.nixlore.dev>
References: <409459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409459#issuecomment-2899052075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-409459-to-release-24.11 origin/release-24.11
cd .worktree/backport-409459-to-release-24.11
git switch --create backport-409459-to-release-24.11
git cherry-pick -x d7211731d89af9d8930fab948a1a372e15119a02
```
