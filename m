From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: 0.2.37 -> 0.2.38
Date: Sat, 06 Jul 2024 08:16:23 +0000
Message-ID: <324907.c2211703329@nixpkgs.nixlore.dev>
In-Reply-To: <324907@nixpkgs.nixlore.dev>
References: <324907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324907#issuecomment-2211703329
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-324907-to-release-24.05 origin/release-24.05
cd .worktree/backport-324907-to-release-24.05
git switch --create backport-324907-to-release-24.05
git cherry-pick -x d785d89506713d739f285f80a8411eb5ff90a9b1
```
