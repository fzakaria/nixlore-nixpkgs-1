From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 6.8.0 -> 6.9.0
Date: Sat, 25 Jan 2025 16:21:35 +0000
Message-ID: <376732.c2614019089@nixpkgs.nixlore.dev>
In-Reply-To: <376732@nixpkgs.nixlore.dev>
References: <376732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376732#issuecomment-2614019089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376732-to-release-24.11 origin/release-24.11
cd .worktree/backport-376732-to-release-24.11
git switch --create backport-376732-to-release-24.11
git cherry-pick -x b457d4c76beace1b85f9edacc3a4103c328ed73b 272fb5babf63d95410023cf6cd214123138c77cb
```
