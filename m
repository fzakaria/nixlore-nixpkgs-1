From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.22.1 -> 1.22.2
Date: Tue, 10 Sep 2024 16:00:17 +0000
Message-ID: <339891.c2341352575@nixpkgs.nixlore.dev>
In-Reply-To: <339891@nixpkgs.nixlore.dev>
References: <339891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339891#issuecomment-2341352575
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339891-to-release-24.05 origin/release-24.05
cd .worktree/backport-339891-to-release-24.05
git switch --create backport-339891-to-release-24.05
git cherry-pick -x 4dc12820710caf520c73fc717f04e8fba53c3d3e
```
