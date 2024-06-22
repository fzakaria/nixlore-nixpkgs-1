From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.0.0 -> 17.1.0
Date: Sat, 22 Jun 2024 14:41:36 +0000
Message-ID: <321428.c2184057541@nixpkgs.nixlore.dev>
In-Reply-To: <321428@nixpkgs.nixlore.dev>
References: <321428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321428#issuecomment-2184057541
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321428-to-release-24.05 origin/release-24.05
cd .worktree/backport-321428-to-release-24.05
git switch --create backport-321428-to-release-24.05
git cherry-pick -x 234181f73713ba3373a22d19982935bbe5e69966
```
