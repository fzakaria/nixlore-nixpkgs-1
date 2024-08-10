From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.0b4 -> 3.13.0rc1
Date: Sat, 10 Aug 2024 12:24:47 +0000
Message-ID: <331511.c2281448701@nixpkgs.nixlore.dev>
In-Reply-To: <331511@nixpkgs.nixlore.dev>
References: <331511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331511#issuecomment-2281448701
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331511-to-release-24.05 origin/release-24.05
cd .worktree/backport-331511-to-release-24.05
git switch --create backport-331511-to-release-24.05
git cherry-pick -x 430a0092826b79389d6f4298c587909aa5d64049
```
