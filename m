From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: add missing libstdc++
Date: Mon, 15 Apr 2024 12:10:31 +0000
Message-ID: <283798.c2056684101@nixpkgs.nixlore.dev>
In-Reply-To: <283798@nixpkgs.nixlore.dev>
References: <283798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283798#issuecomment-2056684101
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-283798-to-release-23.11 origin/release-23.11
cd .worktree/backport-283798-to-release-23.11
git switch --create backport-283798-to-release-23.11
git cherry-pick -x 6c1acf58d92f696dacaeff9c82b92232d2ccb797
```
