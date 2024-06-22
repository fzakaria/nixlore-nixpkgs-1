From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.1 -> 0.3.0
Date: Sat, 22 Jun 2024 12:41:47 +0000
Message-ID: <317447.c2184018315@nixpkgs.nixlore.dev>
In-Reply-To: <317447@nixpkgs.nixlore.dev>
References: <317447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317447#issuecomment-2184018315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317447-to-release-24.05 origin/release-24.05
cd .worktree/backport-317447-to-release-24.05
git switch --create backport-317447-to-release-24.05
git cherry-pick -x c20fe10264b80626c116c54a686b920d85a7c421
```
