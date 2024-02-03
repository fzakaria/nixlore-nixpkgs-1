From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: fix wrapper for non-gnome environments
Date: Sat, 03 Feb 2024 15:34:14 +0000
Message-ID: <285912.c1925360502@nixpkgs.nixlore.dev>
In-Reply-To: <285912@nixpkgs.nixlore.dev>
References: <285912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285912#issuecomment-1925360502
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285912-to-release-23.11 origin/release-23.11
cd .worktree/backport-285912-to-release-23.11
git switch --create backport-285912-to-release-23.11
git cherry-pick -x 37578b19ad8d3ee2440863dda8e8856191c870dc
```
