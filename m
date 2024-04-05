From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: 6.66.0 -> 6.68.0
Date: Fri, 05 Apr 2024 23:52:17 +0000
Message-ID: <301916.c2040791480@nixpkgs.nixlore.dev>
In-Reply-To: <301916@nixpkgs.nixlore.dev>
References: <301916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301916#issuecomment-2040791480
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301916-to-release-23.11 origin/release-23.11
cd .worktree/backport-301916-to-release-23.11
git switch --create backport-301916-to-release-23.11
git cherry-pick -x 80130a355b8b4923df66e2d5a1c700d8c9cf518f
```
