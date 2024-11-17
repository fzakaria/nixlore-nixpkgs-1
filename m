From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: revert boot-breaking systemd-boot change"
Date: Sun, 17 Nov 2024 18:23:43 +0000
Message-ID: <356686.c2481417274@nixpkgs.nixlore.dev>
In-Reply-To: <356686@nixpkgs.nixlore.dev>
References: <356686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356686#issuecomment-2481417274
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356686-to-release-24.11 origin/release-24.11
cd .worktree/backport-356686-to-release-24.11
git switch --create backport-356686-to-release-24.11
git cherry-pick -x 19853b79530b5c99e5e1412aaf9721e0ec3b70bb
```
