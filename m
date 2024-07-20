From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.19.0 -> 1.19.1
Date: Sat, 20 Jul 2024 14:47:54 +0000
Message-ID: <328434.c2241173217@nixpkgs.nixlore.dev>
In-Reply-To: <328434@nixpkgs.nixlore.dev>
References: <328434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328434#issuecomment-2241173217
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328434-to-release-24.05 origin/release-24.05
cd .worktree/backport-328434-to-release-24.05
git switch --create backport-328434-to-release-24.05
git cherry-pick -x dab6fd1b2a1816c9a71f4de629d1808e8ffde0af
```
