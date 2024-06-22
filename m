From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.1
Date: Sat, 22 Jun 2024 23:41:33 +0000
Message-ID: <321047.c2184251836@nixpkgs.nixlore.dev>
In-Reply-To: <321047@nixpkgs.nixlore.dev>
References: <321047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321047#issuecomment-2184251836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-321047-to-release-23.11 origin/release-23.11
cd .worktree/backport-321047-to-release-23.11
git switch --create backport-321047-to-release-23.11
git cherry-pick -x b5b4eec6d1daf67f596f972da7811785a7383a31 4ee62639cdfa344a02c90108fc8a106bcd76f757 935eb15442967e297e439f022af091c2b9fbdb61 e924ef5224c33919f4b46a5e8d8572328506bec1
```
