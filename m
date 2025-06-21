From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qq: 3.2.17-2025.5.21 -> 3.2.18-2025.6.16 and init darwin at 6.9.75-2025.6.16
Date: Sat, 21 Jun 2025 13:07:33 +0000
Message-ID: <417506.c2993572413@nixpkgs.nixlore.dev>
In-Reply-To: <417506@nixpkgs.nixlore.dev>
References: <417506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417506#issuecomment-2993572413
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417506-to-release-25.05 origin/release-25.05
cd .worktree/backport-417506-to-release-25.05
git switch --create backport-417506-to-release-25.05
git cherry-pick -x 2e92942bd137f5a1811fef64a1094bfa59ca98b4 0119a82552b1236b85ee84ede2f85c6ed68898b6 27369153703c55794164226e3f33af05e1e294ca 78d1e97dc817ed9240150ba0a839de221bbd6953
```
