From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: fix build on darwin
Date: Sat, 25 Nov 2023 09:43:30 +0000
Message-ID: <269720.c1826266495@nixpkgs.nixlore.dev>
In-Reply-To: <269720@nixpkgs.nixlore.dev>
References: <269720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269720#issuecomment-1826266495
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-269720-to-release-23.05 origin/release-23.05
cd .worktree/backport-269720-to-release-23.05
git switch --create backport-269720-to-release-23.05
git cherry-pick -x c4e7af7473e7ca28dacb9bc89da9587eb469728d
```
