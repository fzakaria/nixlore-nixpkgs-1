From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamodb-local: 2.5.1 -> 2.5.2
Date: Fri, 21 Jun 2024 18:44:26 +0000
Message-ID: <321351.c2183278077@nixpkgs.nixlore.dev>
In-Reply-To: <321351@nixpkgs.nixlore.dev>
References: <321351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321351#issuecomment-2183278077
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321351-to-release-24.05 origin/release-24.05
cd .worktree/backport-321351-to-release-24.05
git switch --create backport-321351-to-release-24.05
git cherry-pick -x 0ecb1cffb3e42475dc66e5067feba871042f9b23
```
