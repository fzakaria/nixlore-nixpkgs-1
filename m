From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.7.5 -> 1.0.3
Date: Sun, 23 Jun 2024 01:05:46 +0000
Message-ID: <315143.c2184282304@nixpkgs.nixlore.dev>
In-Reply-To: <315143@nixpkgs.nixlore.dev>
References: <315143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315143#issuecomment-2184282304
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315143-to-release-24.05 origin/release-24.05
cd .worktree/backport-315143-to-release-24.05
git switch --create backport-315143-to-release-24.05
git cherry-pick -x f91c4d43eaad88736dd27c3fe2c69cb6e43a5d92
```
