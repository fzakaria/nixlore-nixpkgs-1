From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.38.0 -> 0.38.1
Date: Sun, 03 Dec 2023 10:40:16 +0000
Message-ID: <271773.c1837439269@nixpkgs.nixlore.dev>
In-Reply-To: <271773@nixpkgs.nixlore.dev>
References: <271773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271773#issuecomment-1837439269
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271773-to-release-23.11 origin/release-23.11
cd .worktree/backport-271773-to-release-23.11
git switch --create backport-271773-to-release-23.11
git cherry-pick -x b8617c69c0c0d2f5a687a05b7415dc840638bf5b
```
