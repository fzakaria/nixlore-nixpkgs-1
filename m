From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.1.2 -> 17.2.0
Date: Sun, 21 Jul 2024 11:05:00 +0000
Message-ID: <328391.c2241568316@nixpkgs.nixlore.dev>
In-Reply-To: <328391@nixpkgs.nixlore.dev>
References: <328391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328391#issuecomment-2241568316
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328391-to-release-24.05 origin/release-24.05
cd .worktree/backport-328391-to-release-24.05
git switch --create backport-328391-to-release-24.05
git cherry-pick -x bc90ad3e30583408834af38610f90d980aabd47c
```
