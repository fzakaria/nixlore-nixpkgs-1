From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.3.29 -> 0.3.37
Date: Tue, 19 Nov 2024 14:11:05 +0000
Message-ID: <357076.c2485828225@nixpkgs.nixlore.dev>
In-Reply-To: <357076@nixpkgs.nixlore.dev>
References: <357076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357076#issuecomment-2485828225
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357076-to-release-24.05 origin/release-24.05
cd .worktree/backport-357076-to-release-24.05
git switch --create backport-357076-to-release-24.05
git cherry-pick -x 74989eae3c818309aca5b61bd9fc30e77cdd38de
```
