From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma 5.27.10
Date: Wed, 06 Dec 2023 08:51:39 +0000
Message-ID: <272417.c1842449198@nixpkgs.nixlore.dev>
In-Reply-To: <272417@nixpkgs.nixlore.dev>
References: <272417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272417#issuecomment-1842449198
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272417-to-release-23.11 origin/release-23.11
cd .worktree/backport-272417-to-release-23.11
git switch --create backport-272417-to-release-23.11
git cherry-pick -x fd0d901b59d408e95970901b04019ad6d2025661 2bf5d1fa458ffb3487dd230888e8cc0f37e76040
```
