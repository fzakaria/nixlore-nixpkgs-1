From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_128: 128.1.0 -> 128.5.0
Date: Fri, 06 Dec 2024 05:02:54 +0000
Message-ID: <359332.c2522151106@nixpkgs.nixlore.dev>
In-Reply-To: <359332@nixpkgs.nixlore.dev>
References: <359332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359332#issuecomment-2522151106
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-359332-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-359332-to-staging-24.05
git switch --create backport-359332-to-staging-24.05
git cherry-pick -x 54be89e224f2e308fc4643a9be7c5c15336cc375
```
