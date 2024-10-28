From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysstat: adopt, set mainProgram
Date: Mon, 28 Oct 2024 10:32:29 +0000
Message-ID: <351266.c2441199547@nixpkgs.nixlore.dev>
In-Reply-To: <351266@nixpkgs.nixlore.dev>
References: <351266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351266#issuecomment-2441199547
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351266-to-release-24.05 origin/release-24.05
cd .worktree/backport-351266-to-release-24.05
git switch --create backport-351266-to-release-24.05
git cherry-pick -x f40c74785ce3ddfcb4ddd62e4d4f44237e75a528 3db12634018c7ecb0267a022f220df2142e76817 f251273e4174dfd2b500b7691ac85416af174a36
```
