From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.30.0 -> 3.30.1
Date: Fri, 14 Feb 2025 15:54:28 +0000
Message-ID: <381103.c2659693896@nixpkgs.nixlore.dev>
In-Reply-To: <381103@nixpkgs.nixlore.dev>
References: <381103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381103#issuecomment-2659693896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381103-to-release-24.11 origin/release-24.11
cd .worktree/backport-381103-to-release-24.11
git switch --create backport-381103-to-release-24.11
git cherry-pick -x c9974b78fe3fcc54d61b8e318e7c49ceb1779a65
```
