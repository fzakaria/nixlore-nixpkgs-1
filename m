From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 6.4.3 -> 7.0.0
Date: Thu, 24 Apr 2025 20:01:47 +0000
Message-ID: <401381.c2828726969@nixpkgs.nixlore.dev>
In-Reply-To: <401381@nixpkgs.nixlore.dev>
References: <401381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401381#issuecomment-2828726969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401381-to-release-24.11 origin/release-24.11
cd .worktree/backport-401381-to-release-24.11
git switch --create backport-401381-to-release-24.11
git cherry-pick -x 591d01b474a14d81ec115e969b7836b8416ab348
```
