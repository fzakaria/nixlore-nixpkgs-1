From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightfox-gtk-theme: 0-unstable-2024-07-22 -> 0-unstable-2024-09-12
Date: Thu, 26 Sep 2024 21:58:31 +0000
Message-ID: <342741.c2378010799@nixpkgs.nixlore.dev>
In-Reply-To: <342741@nixpkgs.nixlore.dev>
References: <342741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342741#issuecomment-2378010799
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342741-to-release-24.05 origin/release-24.05
cd .worktree/backport-342741-to-release-24.05
git switch --create backport-342741-to-release-24.05
git cherry-pick -x 4f1cc0947de9ed9f874e7c6eb71c0f10f51f528c
```
