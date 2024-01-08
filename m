From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.53.1 -> 0.54.0
Date: Mon, 08 Jan 2024 12:24:15 +0000
Message-ID: <279344.c1880903202@nixpkgs.nixlore.dev>
In-Reply-To: <279344@nixpkgs.nixlore.dev>
References: <279344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279344#issuecomment-1880903202
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279344-to-release-23.11 origin/release-23.11
cd .worktree/backport-279344-to-release-23.11
git switch --create backport-279344-to-release-23.11
git cherry-pick -x 0668d341012923d2a2a129959619dba6d1b48059
```
