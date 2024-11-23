From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.11.12.08.02.stable_02 -> 0.2024.11.19.08.02.stable_01
Date: Sat, 23 Nov 2024 14:10:22 +0000
Message-ID: <358149.c2495492259@nixpkgs.nixlore.dev>
In-Reply-To: <358149@nixpkgs.nixlore.dev>
References: <358149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358149#issuecomment-2495492259
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-358149-to-release-24.05 origin/release-24.05
cd .worktree/backport-358149-to-release-24.05
git switch --create backport-358149-to-release-24.05
git cherry-pick -x fb9d2d5f7d86e89291ab8b689ae072a27e5f60e9
```
