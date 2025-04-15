From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: 2.5.1 -> 2.5.2
Date: Tue, 15 Apr 2025 10:44:38 +0000
Message-ID: <398697.c2804628637@nixpkgs.nixlore.dev>
In-Reply-To: <398697@nixpkgs.nixlore.dev>
References: <398697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398697#issuecomment-2804628637
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398697-to-release-24.11 origin/release-24.11
cd .worktree/backport-398697-to-release-24.11
git switch --create backport-398697-to-release-24.11
git cherry-pick -x f5125c0c10aff116559ccb85d2c9ac4514047981
```
