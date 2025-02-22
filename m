From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.75.178 -> 1.75.180
Date: Sat, 22 Feb 2025 11:27:23 +0000
Message-ID: <383497.c2676156016@nixpkgs.nixlore.dev>
In-Reply-To: <383497@nixpkgs.nixlore.dev>
References: <383497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383497#issuecomment-2676156016
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383497-to-release-24.11 origin/release-24.11
cd .worktree/backport-383497-to-release-24.11
git switch --create backport-383497-to-release-24.11
git cherry-pick -x ed969e8c8877d443eb22c19c5ccd34abf8de2f5b
```
