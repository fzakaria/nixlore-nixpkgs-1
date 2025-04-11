From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: 137.0b10 -> 138.0b5
Date: Fri, 11 Apr 2025 03:13:36 +0000
Message-ID: <397764.c2795732092@nixpkgs.nixlore.dev>
In-Reply-To: <397764@nixpkgs.nixlore.dev>
References: <397764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397764#issuecomment-2795732092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397764-to-release-24.11 origin/release-24.11
cd .worktree/backport-397764-to-release-24.11
git switch --create backport-397764-to-release-24.11
git cherry-pick -x 25c16b0bbf65d94149aa31776ce67508743288c7
```
