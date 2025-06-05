From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: 2.17.0 -> 2.17.1
Date: Thu, 05 Jun 2025 22:07:13 +0000
Message-ID: <413933.c2946504152@nixpkgs.nixlore.dev>
In-Reply-To: <413933@nixpkgs.nixlore.dev>
References: <413933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413933#issuecomment-2946504152
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413933-to-release-25.05 origin/release-25.05
cd .worktree/backport-413933-to-release-25.05
git switch --create backport-413933-to-release-25.05
git cherry-pick -x f1d85a79074a6d3fb245e3f0015fb3587ad3dd5e
```
