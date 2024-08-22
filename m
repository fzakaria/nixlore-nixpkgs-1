From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.15.0 -> 1.15.4
Date: Thu, 22 Aug 2024 02:20:55 +0000
Message-ID: <336188.c2303550214@nixpkgs.nixlore.dev>
In-Reply-To: <336188@nixpkgs.nixlore.dev>
References: <336188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336188#issuecomment-2303550214
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336188-to-release-24.05 origin/release-24.05
cd .worktree/backport-336188-to-release-24.05
git switch --create backport-336188-to-release-24.05
git cherry-pick -x 27d5b878eabcf7e9fd88ab7e58e96916da59bf42
```
