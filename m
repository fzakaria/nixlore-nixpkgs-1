From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.18.2 -> 0.18.3
Date: Thu, 12 Sep 2024 22:18:18 +0000
Message-ID: <341443.c2347339856@nixpkgs.nixlore.dev>
In-Reply-To: <341443@nixpkgs.nixlore.dev>
References: <341443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341443#issuecomment-2347339856
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341443-to-release-24.05 origin/release-24.05
cd .worktree/backport-341443-to-release-24.05
git switch --create backport-341443-to-release-24.05
git cherry-pick -x 0043156d184c61a084a79972e9fb99f2622054dc
```
