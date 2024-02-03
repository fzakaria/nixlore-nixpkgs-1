From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.6.7 -> 0.6.8
Date: Sat, 03 Feb 2024 15:39:09 +0000
Message-ID: <285970.c1925361724@nixpkgs.nixlore.dev>
In-Reply-To: <285970@nixpkgs.nixlore.dev>
References: <285970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285970#issuecomment-1925361724
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285970-to-release-23.11 origin/release-23.11
cd .worktree/backport-285970-to-release-23.11
git switch --create backport-285970-to-release-23.11
git cherry-pick -x 36a0363e6f8afcbd2c95364c0b9e084d1f769824
```
