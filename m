From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.14.10 -> 0.14.11
Date: Tue, 06 Feb 2024 14:35:54 +0000
Message-ID: <286681.c1929877794@nixpkgs.nixlore.dev>
In-Reply-To: <286681@nixpkgs.nixlore.dev>
References: <286681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286681#issuecomment-1929877794
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-286681-to-release-23.11 origin/release-23.11
cd .worktree/backport-286681-to-release-23.11
git switch --create backport-286681-to-release-23.11
git cherry-pick -x 31f8693c31130e6935a8d2d6d32d4c003d75f820
```
