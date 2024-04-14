From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Plasma 5: 5.27.10 -> 5.27.11
Date: Sun, 14 Apr 2024 07:26:54 +0000
Message-ID: <303972.c2053945145@nixpkgs.nixlore.dev>
In-Reply-To: <303972@nixpkgs.nixlore.dev>
References: <303972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303972#issuecomment-2053945145
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-303972-to-release-23.11 origin/release-23.11
cd .worktree/backport-303972-to-release-23.11
git switch --create backport-303972-to-release-23.11
git cherry-pick -x a8800e7f5f6e0442c8dca1fc0982dbd11316294b
```
