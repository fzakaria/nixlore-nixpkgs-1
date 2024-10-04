From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavebox: 10.129.27-2 -> 10.129.29-2
Date: Fri, 04 Oct 2024 09:29:29 +0000
Message-ID: <345988.c2393270869@nixpkgs.nixlore.dev>
In-Reply-To: <345988@nixpkgs.nixlore.dev>
References: <345988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345988#issuecomment-2393270869
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345988-to-release-24.05 origin/release-24.05
cd .worktree/backport-345988-to-release-24.05
git switch --create backport-345988-to-release-24.05
git cherry-pick -x d717e707a93cb4654a0837bb67635d3fafe1043b
```
