From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.8.9 -> 1.9.0
Date: Fri, 21 Jun 2024 19:17:38 +0000
Message-ID: <321526.c2183321384@nixpkgs.nixlore.dev>
In-Reply-To: <321526@nixpkgs.nixlore.dev>
References: <321526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321526#issuecomment-2183321384
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321526-to-release-24.05 origin/release-24.05
cd .worktree/backport-321526-to-release-24.05
git switch --create backport-321526-to-release-24.05
git cherry-pick -x 9e7c922448c923a629f0aea4209aa2aa95bb0f50
```
