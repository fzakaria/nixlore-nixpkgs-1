From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: apply patch for CVE-2023-45866
Date: Thu, 07 Dec 2023 19:24:11 +0000
Message-ID: <272672.c1845969818@nixpkgs.nixlore.dev>
In-Reply-To: <272672@nixpkgs.nixlore.dev>
References: <272672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272672#issuecomment-1845969818
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-272672-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-272672-to-staging-23.05
git switch --create backport-272672-to-staging-23.05
git cherry-pick -x 7d7f66dfba9f239f15aaec6512afb3443bbae915
```
