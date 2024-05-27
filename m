From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_14: fix broken bindings again
Date: Mon, 27 May 2024 19:40:53 +0000
Message-ID: <275936.c2133978487@nixpkgs.nixlore.dev>
In-Reply-To: <275936@nixpkgs.nixlore.dev>
References: <275936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275936#issuecomment-2133978487
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-275936-to-release-23.11 origin/release-23.11
cd .worktree/backport-275936-to-release-23.11
git switch --create backport-275936-to-release-23.11
git cherry-pick -x 6afc8c26753f5b8219fe97d6a0c7f65af08102e8
```
