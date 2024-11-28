From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.62.0 -> 2.63.0
Date: Thu, 28 Nov 2024 08:43:46 +0000
Message-ID: <359702.c2505554258@nixpkgs.nixlore.dev>
In-Reply-To: <359702@nixpkgs.nixlore.dev>
References: <359702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359702#issuecomment-2505554258
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-359702-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-359702-to-staging-24.11
git switch --create backport-359702-to-staging-24.11
git cherry-pick -x 64d681ac931f182518b09909a217bca527ff9a71
```
