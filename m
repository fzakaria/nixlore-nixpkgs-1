From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Fix regression in builder script
Date: Sat, 14 Sep 2024 17:16:13 +0000
Message-ID: <323962.c2351066091@nixpkgs.nixlore.dev>
In-Reply-To: <323962@nixpkgs.nixlore.dev>
References: <323962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323962#issuecomment-2351066091
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323962-to-release-24.05 origin/release-24.05
cd .worktree/backport-323962-to-release-24.05
git switch --create backport-323962-to-release-24.05
git cherry-pick -x 251b0c958fe97380fdbca35f329de2419c9bb010
```
