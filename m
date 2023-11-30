From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: Move changelog entry for yama
Date: Thu, 30 Nov 2023 17:31:03 +0000
Message-ID: <271171.c1834236597@nixpkgs.nixlore.dev>
In-Reply-To: <271171@nixpkgs.nixlore.dev>
References: <271171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271171#issuecomment-1834236597
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271171-to-release-23.11 origin/release-23.11
cd .worktree/backport-271171-to-release-23.11
git switch --create backport-271171-to-release-23.11
git cherry-pick -x 829c9a1b82822098f4fe5789a2e0c5b85ec7df6d
```
