From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: 0.14.0 -> 0.15.1
Date: Tue, 11 Feb 2025 07:44:29 +0000
Message-ID: <381043.c2650036848@nixpkgs.nixlore.dev>
In-Reply-To: <381043@nixpkgs.nixlore.dev>
References: <381043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381043#issuecomment-2650036848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381043-to-release-24.11 origin/release-24.11
cd .worktree/backport-381043-to-release-24.11
git switch --create backport-381043-to-release-24.11
git cherry-pick -x b7a65e85e59a65d33dd0594b91564e3e54c977f5
```
