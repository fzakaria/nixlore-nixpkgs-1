From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: 1.43.0-50018 -> 1.43.1-50198
Date: Fri, 24 May 2024 12:07:03 +0000
Message-ID: <313443.c2129370322@nixpkgs.nixlore.dev>
In-Reply-To: <313443@nixpkgs.nixlore.dev>
References: <313443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313443#issuecomment-2129370322
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-313443-to-release-24.05 origin/release-24.05
cd .worktree/backport-313443-to-release-24.05
git switch --create backport-313443-to-release-24.05
git cherry-pick -x 7f6d5b032ad25d54c50a51282e43fae37f2f1b48
```
