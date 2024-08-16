From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add options for graceful node shutdown and kubelet config
Date: Fri, 16 Aug 2024 10:59:34 +0000
Message-ID: <328385.c2293295632@nixpkgs.nixlore.dev>
In-Reply-To: <328385@nixpkgs.nixlore.dev>
References: <328385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328385#issuecomment-2293295632
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328385-to-release-24.05 origin/release-24.05
cd .worktree/backport-328385-to-release-24.05
git switch --create backport-328385-to-release-24.05
git cherry-pick -x c58c1e8f55f453168f68816566bae6d574ffb755
```
