From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: Deduping
Date: Mon, 27 May 2024 19:53:39 +0000
Message-ID: <268812.c2133989810@nixpkgs.nixlore.dev>
In-Reply-To: <268812@nixpkgs.nixlore.dev>
References: <268812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268812#issuecomment-2133989810
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-268812-to-release-23.11 origin/release-23.11
cd .worktree/backport-268812-to-release-23.11
git switch --create backport-268812-to-release-23.11
git cherry-pick -x 2902f99c5734c0eebf265b4009dfccb5703aa9e1 5ac86a99e7e1c3374c8a5bd28599026e5450ae06 e6751897e0209add93b7ee9725e7479dea25c873 c1e1a583a02f1a7ee34b822a09ee2a5bae184396 b59fd202d70faa17d0150bae3dd81d3461545a10 f6749cddad78531de21e0779c0251f66976e8098
```
