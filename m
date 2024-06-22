From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: fix version conditionals
Date: Sat, 22 Jun 2024 06:46:14 +0000
Message-ID: <321675.c2183860013@nixpkgs.nixlore.dev>
In-Reply-To: <321675@nixpkgs.nixlore.dev>
References: <321675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321675#issuecomment-2183860013
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-321675-to-release-23.11 origin/release-23.11
cd .worktree/backport-321675-to-release-23.11
git switch --create backport-321675-to-release-23.11
git cherry-pick -x 4e53a53767f558c5b1f260616d545371a77dd9a9
```
