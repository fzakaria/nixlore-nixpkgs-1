From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initool: 0.14.1 -> 0.15.0
Date: Tue, 21 May 2024 12:07:38 +0000
Message-ID: <312889.c2122488306@nixpkgs.nixlore.dev>
In-Reply-To: <312889@nixpkgs.nixlore.dev>
References: <312889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312889#issuecomment-2122488306
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312889-to-release-23.11 origin/release-23.11
cd .worktree/backport-312889-to-release-23.11
git switch --create backport-312889-to-release-23.11
git cherry-pick -x 64cba0525ad617bb7c9301a438cf67ee0fdcea0a
```
