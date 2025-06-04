From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 04 Jun 2025 18:15:20 +0000
Message-ID: <409572.c2940952223@nixpkgs.nixlore.dev>
In-Reply-To: <409572@nixpkgs.nixlore.dev>
References: <409572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409572#issuecomment-2940952223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409572-to-release-25.05 origin/release-25.05
cd .worktree/backport-409572-to-release-25.05
git switch --create backport-409572-to-release-25.05
git cherry-pick -x 515e5fe4cc7e102199988d4010de70ccbbb7b1bb c332cf3d2935fd8bedae280158e2ce742c8596d1
```
