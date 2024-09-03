From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: 2.23.0 -> 2.31.0
Date: Tue, 03 Sep 2024 11:21:02 +0000
Message-ID: <326932.c2326269751@nixpkgs.nixlore.dev>
In-Reply-To: <326932@nixpkgs.nixlore.dev>
References: <326932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326932#issuecomment-2326269751
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326932-to-release-24.05 origin/release-24.05
cd .worktree/backport-326932-to-release-24.05
git switch --create backport-326932-to-release-24.05
git cherry-pick -x 62d3695980f8e358bd7a92c754d8fb43025e6e47 37389104d7be12500a873b3d01f14340470e963c
```
