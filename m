From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmp: 4.6.2 -> 4.6.3
Date: Tue, 20 May 2025 15:21:55 +0000
Message-ID: <407247.c2894849856@nixpkgs.nixlore.dev>
In-Reply-To: <407247@nixpkgs.nixlore.dev>
References: <407247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407247#issuecomment-2894849856
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407247-to-release-24.11 origin/release-24.11
cd .worktree/backport-407247-to-release-24.11
git switch --create backport-407247-to-release-24.11
git cherry-pick -x 502d9ad1699817cd3fa5c37a977ab5a421c28b46
```
