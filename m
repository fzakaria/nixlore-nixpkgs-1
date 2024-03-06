From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.14.14 -> 0.14.15
Date: Wed, 06 Mar 2024 13:50:11 +0000
Message-ID: <293689.c1980919532@nixpkgs.nixlore.dev>
In-Reply-To: <293689@nixpkgs.nixlore.dev>
References: <293689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293689#issuecomment-1980919532
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293689-to-release-23.11 origin/release-23.11
cd .worktree/backport-293689-to-release-23.11
git switch --create backport-293689-to-release-23.11
git cherry-pick -x c4c30b47c7caba77e46c5e58a4c933cafa868a1e
```
