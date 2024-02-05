From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Mon, 05 Feb 2024 16:09:10 +0000
Message-ID: <264957.c1927343679@nixpkgs.nixlore.dev>
In-Reply-To: <264957@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#issuecomment-1927343679
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-264957-to-release-23.11 origin/release-23.11
cd .worktree/backport-264957-to-release-23.11
git switch --create backport-264957-to-release-23.11
git cherry-pick -x 81e926c88b0dc56e36b6a4a650a855e50b3aea1e
```
