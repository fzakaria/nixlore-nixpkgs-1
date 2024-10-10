From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.83.2 -> 1.84.2
Date: Thu, 10 Oct 2024 22:19:09 +0000
Message-ID: <347708.c2406139000@nixpkgs.nixlore.dev>
In-Reply-To: <347708@nixpkgs.nixlore.dev>
References: <347708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347708#issuecomment-2406139000
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347708-to-release-24.05 origin/release-24.05
cd .worktree/backport-347708-to-release-24.05
git switch --create backport-347708-to-release-24.05
git cherry-pick -x 3b66f6f8fd7615971fc08992342bed2c0d12d40f
```
