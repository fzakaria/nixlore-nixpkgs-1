From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode-dts2repl: 0-unstable-2024-05-21 -> 0-unstable-2024-05-29
Date: Thu, 30 May 2024 12:41:09 +0000
Message-ID: <315716.c2139470476@nixpkgs.nixlore.dev>
In-Reply-To: <315716@nixpkgs.nixlore.dev>
References: <315716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315716#issuecomment-2139470476
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315716-to-release-24.05 origin/release-24.05
cd .worktree/backport-315716-to-release-24.05
git switch --create backport-315716-to-release-24.05
git cherry-pick -x 4a026b51954fa6a0aa5dabad0cc00c89bf89d0df
```
