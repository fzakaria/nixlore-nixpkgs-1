From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantomas: 6.3.7 -> 6.3.8
Date: Fri, 07 Jun 2024 21:22:31 +0000
Message-ID: <317821.c2155575178@nixpkgs.nixlore.dev>
In-Reply-To: <317821@nixpkgs.nixlore.dev>
References: <317821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317821#issuecomment-2155575178
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317821-to-release-24.05 origin/release-24.05
cd .worktree/backport-317821-to-release-24.05
git switch --create backport-317821-to-release-24.05
git cherry-pick -x bb280b8149c64ed7a4435c2b3d059ad930d7e0e7
```
