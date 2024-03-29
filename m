From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: 7.4.0-beta.1 -> 7.4.0-beta.2
Date: Fri, 29 Mar 2024 14:24:13 +0000
Message-ID: <299855.c2027316807@nixpkgs.nixlore.dev>
In-Reply-To: <299855@nixpkgs.nixlore.dev>
References: <299855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299855#issuecomment-2027316807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-299855-to-release-23.11 origin/release-23.11
cd .worktree/backport-299855-to-release-23.11
git switch --create backport-299855-to-release-23.11
git cherry-pick -x 6aa10cea25fd1e3c302b5878240b325e7d642571
```
