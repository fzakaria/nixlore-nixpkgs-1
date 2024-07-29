From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk_2: 2.3.1 -> 2.4
Date: Mon, 29 Jul 2024 13:09:24 +0000
Message-ID: <326960.c2255897028@nixpkgs.nixlore.dev>
In-Reply-To: <326960@nixpkgs.nixlore.dev>
References: <326960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326960#issuecomment-2255897028
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326960-to-release-24.05 origin/release-24.05
cd .worktree/backport-326960-to-release-24.05
git switch --create backport-326960-to-release-24.05
git cherry-pick -x bdb085d86877575d256d636e2a01ff75f75b5f65
```
