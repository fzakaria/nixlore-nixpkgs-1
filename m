From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 137.0.1 -> 137.0.2
Date: Tue, 15 Apr 2025 22:55:01 +0000
Message-ID: <398703.c2807711844@nixpkgs.nixlore.dev>
In-Reply-To: <398703@nixpkgs.nixlore.dev>
References: <398703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398703#issuecomment-2807711844
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398703-to-release-24.11 origin/release-24.11
cd .worktree/backport-398703-to-release-24.11
git switch --create backport-398703-to-release-24.11
git cherry-pick -x cff2317a6dac53a5b7af4ec0a887319ede972bee 04c294cacfc880b95b32839fbc2dfd4e61dcd245
```
