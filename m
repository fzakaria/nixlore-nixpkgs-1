From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.11.5 -> 17.1.1
Date: Tue, 02 Jul 2024 18:15:24 +0000
Message-ID: <313984.c2204003339@nixpkgs.nixlore.dev>
In-Reply-To: <313984@nixpkgs.nixlore.dev>
References: <313984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313984#issuecomment-2204003339
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-313984-to-release-24.05 origin/release-24.05
cd .worktree/backport-313984-to-release-24.05
git switch --create backport-313984-to-release-24.05
git cherry-pick -x ebdf49aabc842330a138dedc76c6bc90a67c48a4 59583de9d12cfdfcedccaf76b1bc112cfc404a11 b4d242907c92965bade293a68e1d89ea4411fbc1 d7fd9d19b2e806a29817518cc1d12fc40af0033b
```
