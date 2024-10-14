From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix-direnv`: 3.0.5 -> 3.0.6
Date: Mon, 14 Oct 2024 22:26:03 +0000
Message-ID: <339358.c2412439770@nixpkgs.nixlore.dev>
In-Reply-To: <339358@nixpkgs.nixlore.dev>
References: <339358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339358#issuecomment-2412439770
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339358-to-release-24.05 origin/release-24.05
cd .worktree/backport-339358-to-release-24.05
git switch --create backport-339358-to-release-24.05
git cherry-pick -x a4626d4bc8273ae9e4bf34c9c83e9710f93b9791 ea8ab50f9e8c3f782145124ca48ffa6a225e0504
```
