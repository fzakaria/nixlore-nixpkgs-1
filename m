From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mandown: 1.10.1 -> 1.11.1
Date: Sun, 19 Jan 2025 14:18:14 +0000
Message-ID: <371362.c2600880847@nixpkgs.nixlore.dev>
In-Reply-To: <371362@nixpkgs.nixlore.dev>
References: <371362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371362#issuecomment-2600880847
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371362-to-release-24.11 origin/release-24.11
cd .worktree/backport-371362-to-release-24.11
git switch --create backport-371362-to-release-24.11
git cherry-pick -x c3d6a191472f22fd7d3a70d597867f231ba0a129 c59e3ea1085b26cdc39a97a0bc624b618311458d 210b2262a96a03a7dfd2f9e74cd568047cafcaf8 479b592b84f157bc0ef4a3931d429497e70276d2
```
