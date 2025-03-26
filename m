From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-proxy: 0.15.9 -> 0.15.10
Date: Wed, 26 Mar 2025 22:20:56 +0000
Message-ID: <393460.c2755870761@nixpkgs.nixlore.dev>
In-Reply-To: <393460@nixpkgs.nixlore.dev>
References: <393460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393460#issuecomment-2755870761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393460-to-release-24.11 origin/release-24.11
cd .worktree/backport-393460-to-release-24.11
git switch --create backport-393460-to-release-24.11
git cherry-pick -x f4e3d7405736b9e709b2de036775fec5d1565073
```
