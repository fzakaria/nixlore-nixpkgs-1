From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 7.12.0 -> 7.13.0, signal-desktop-beta: 7.13.0-beta.1 -> 7.14.0-beta.1
Date: Sat, 22 Jun 2024 21:49:39 +0000
Message-ID: <321404.c2184200869@nixpkgs.nixlore.dev>
In-Reply-To: <321404@nixpkgs.nixlore.dev>
References: <321404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321404#issuecomment-2184200869
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-321404-to-release-23.11 origin/release-23.11
cd .worktree/backport-321404-to-release-23.11
git switch --create backport-321404-to-release-23.11
git cherry-pick -x 2e0b448b9bbeb06f1c8dac0298008f19c3bdde39 fc5e4c49e6d582ef00e171045ff338fe1f527fe7
```
