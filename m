From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: 1.36.33 -> 1.36.34
Date: Wed, 25 Sep 2024 21:01:24 +0000
Message-ID: <344287.c2375251387@nixpkgs.nixlore.dev>
In-Reply-To: <344287@nixpkgs.nixlore.dev>
References: <344287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344287#issuecomment-2375251387
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344287-to-release-24.05 origin/release-24.05
cd .worktree/backport-344287-to-release-24.05
git switch --create backport-344287-to-release-24.05
git cherry-pick -x 68324b7d54eee424a83db49dfbfb652eea0c9cc3
```
