From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.74.0 -> 1.74.1
Date: Fri, 24 May 2024 12:07:13 +0000
Message-ID: <313361.c2129370590@nixpkgs.nixlore.dev>
In-Reply-To: <313361@nixpkgs.nixlore.dev>
References: <313361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313361#issuecomment-2129370590
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-313361-to-release-24.05 origin/release-24.05
cd .worktree/backport-313361-to-release-24.05
git switch --create backport-313361-to-release-24.05
git cherry-pick -x 3ff593a54d58295b5940207dea2fb4b6923928a3
```
