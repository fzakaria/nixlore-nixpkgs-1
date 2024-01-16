From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trace-cmd: search path properly when running commands
Date: Tue, 16 Jan 2024 04:21:42 +0000
Message-ID: <281143.c1893048768@nixpkgs.nixlore.dev>
In-Reply-To: <281143@nixpkgs.nixlore.dev>
References: <281143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281143#issuecomment-1893048768
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281143-to-release-23.11 origin/release-23.11
cd .worktree/backport-281143-to-release-23.11
git switch --create backport-281143-to-release-23.11
git cherry-pick -x cd5fd58b7213553692e9552a4d0185e034e22b4f
```
