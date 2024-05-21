From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.10.1 -> 1.10.2
Date: Tue, 21 May 2024 23:03:00 +0000
Message-ID: <313364.c2123568272@nixpkgs.nixlore.dev>
In-Reply-To: <313364@nixpkgs.nixlore.dev>
References: <313364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313364#issuecomment-2123568272
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-313364-to-release-23.11 origin/release-23.11
cd .worktree/backport-313364-to-release-23.11
git switch --create backport-313364-to-release-23.11
git cherry-pick -x 5fddf003eeacc8f5e34d833914f4f80d3b0cfe22
```
