From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonplus: 0.4.23 -> 0.4.24
Date: Tue, 18 Feb 2025 20:22:22 +0000
Message-ID: <382942.c2666854174@nixpkgs.nixlore.dev>
In-Reply-To: <382942@nixpkgs.nixlore.dev>
References: <382942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382942#issuecomment-2666854174
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382942-to-release-24.11 origin/release-24.11
cd .worktree/backport-382942-to-release-24.11
git switch --create backport-382942-to-release-24.11
git cherry-pick -x 12f61a1118d61b4c16a296c51767b2fb5642a60a
```
