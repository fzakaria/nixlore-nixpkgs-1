From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Thu, 18 Jul 2024 13:00:47 +0000
Message-ID: <326947.c2236437090@nixpkgs.nixlore.dev>
In-Reply-To: <326947@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2236437090
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326947-to-release-24.05 origin/release-24.05
cd .worktree/backport-326947-to-release-24.05
git switch --create backport-326947-to-release-24.05
git cherry-pick -x 4349a61a715bb29e0c326076f3666a8c419130ec d5d501b799ab338b5262cbe3fa771a9dc49a512a fe3e80ad3883e9ddf9b3f471692b8f5f2c3033d2
```
