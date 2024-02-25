From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.17.3-beta -> 0.17.4-beta
Date: Sun, 25 Feb 2024 20:16:59 +0000
Message-ID: <291141.c1963049302@nixpkgs.nixlore.dev>
In-Reply-To: <291141@nixpkgs.nixlore.dev>
References: <291141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291141#issuecomment-1963049302
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291141-to-release-23.11 origin/release-23.11
cd .worktree/backport-291141-to-release-23.11
git switch --create backport-291141-to-release-23.11
git cherry-pick -x e59c530c30136017376f1c59678f96ef406fc0e0
```
