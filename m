From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: 0-unstable-2024-06-30 -> 0-unstable-2024-09-06
Date: Tue, 10 Sep 2024 06:54:51 +0000
Message-ID: <340205.c2339819030@nixpkgs.nixlore.dev>
In-Reply-To: <340205@nixpkgs.nixlore.dev>
References: <340205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340205#issuecomment-2339819030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340205-to-release-24.05 origin/release-24.05
cd .worktree/backport-340205-to-release-24.05
git switch --create backport-340205-to-release-24.05
git cherry-pick -x 9e3da66707792441ca4e7296e5e0a95e2ac7b902
```
