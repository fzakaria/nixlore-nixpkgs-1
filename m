From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: 1.42.1-49918 -> 1.43.0-50018
Date: Fri, 17 May 2024 21:46:11 +0000
Message-ID: <312278.c2118419220@nixpkgs.nixlore.dev>
In-Reply-To: <312278@nixpkgs.nixlore.dev>
References: <312278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312278#issuecomment-2118419220
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312278-to-release-23.11 origin/release-23.11
cd .worktree/backport-312278-to-release-23.11
git switch --create backport-312278-to-release-23.11
git cherry-pick -x a8c7dc8d45772400956ae9d45fe53d83b3015b6b
```
