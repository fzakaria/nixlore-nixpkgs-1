From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 5.8.1 -> 5.9.0
Date: Sat, 28 Sep 2024 12:57:19 +0000
Message-ID: <344301.c2380631875@nixpkgs.nixlore.dev>
In-Reply-To: <344301@nixpkgs.nixlore.dev>
References: <344301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344301#issuecomment-2380631875
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344301-to-release-24.05 origin/release-24.05
cd .worktree/backport-344301-to-release-24.05
git switch --create backport-344301-to-release-24.05
git cherry-pick -x 7551b15350ed87b2cb9df794d997b6fd7b451a0d
```
