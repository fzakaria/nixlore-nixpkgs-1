From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-autoinherit: 0.1.4 -> 0.1.5
Date: Tue, 30 Apr 2024 13:25:22 +0000
Message-ID: <307979.c2085332136@nixpkgs.nixlore.dev>
In-Reply-To: <307979@nixpkgs.nixlore.dev>
References: <307979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307979#issuecomment-2085332136
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-307979-to-release-23.11 origin/release-23.11
cd .worktree/backport-307979-to-release-23.11
git switch --create backport-307979-to-release-23.11
git cherry-pick -x 3aea6ac7b6045182e993986d6e239816fe780eb9
```
