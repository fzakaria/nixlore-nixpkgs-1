From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: 6.3.5 -> 6.3.7
Date: Sat, 23 Dec 2023 13:37:28 +0000
Message-ID: <273821.c1868296527@nixpkgs.nixlore.dev>
In-Reply-To: <273821@nixpkgs.nixlore.dev>
References: <273821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273821#issuecomment-1868296527
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273821-to-release-23.11 origin/release-23.11
cd .worktree/backport-273821-to-release-23.11
git switch --create backport-273821-to-release-23.11
git cherry-pick -x fe98636ee4382518d1ad49598916130594059f19
```
