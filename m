From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.2 -> 0.10.3
Date: Tue, 28 Jan 2025 11:28:10 +0000
Message-ID: <367183.c2618730395@nixpkgs.nixlore.dev>
In-Reply-To: <367183@nixpkgs.nixlore.dev>
References: <367183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367183#issuecomment-2618730395
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367183-to-release-24.11 origin/release-24.11
cd .worktree/backport-367183-to-release-24.11
git switch --create backport-367183-to-release-24.11
git cherry-pick -x cfde5507959d5b0130233a7337af82aab5d43e43
```
