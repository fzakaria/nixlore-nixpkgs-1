From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsass: add patch for CVE-2022-26592, CVE-2022-43357 & CVE-2022-43358
Date: Wed, 20 Dec 2023 09:23:25 +0000
Message-ID: <274726.c1864129757@nixpkgs.nixlore.dev>
In-Reply-To: <274726@nixpkgs.nixlore.dev>
References: <274726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274726#issuecomment-1864129757
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-274726-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-274726-to-staging-23.05
git switch --create backport-274726-to-staging-23.05
git cherry-pick -x 38d918c0fe7b659070fd5818ab3e361807aca28b 328542368f1a39b1725a4af0e1b348770ee23b5f
```
